//
//  IngresoDataView.swift
//  AnalisisFinanciero
//
//  Created by Jheremy Delgado on 19/05/26.
//


import SwiftUI
 
struct IngresoDataView: View {
 
    @State private var activoCorriente = ""
    @State private var pasivoCorriente = ""
    @State private var activoTotal = ""
    @State private var pasivoTotal = ""
    @State private var ventasNetas = ""
    @State private var utilidadNeta = ""
 
    @State private var mostrarError = false
    @State private var mensajeError = ""
    @State private var navegarResultados = false
    @State private var indicadores: IndicadoresFinancieros?
 
    var body: some View {
        ScrollView {
            VStack(spacing: 0) {
 
                // Header
                headerView
 
                // Formulario
                VStack(spacing: 16) {
                    sectionTitle("Activos y Pasivos")
 
                    campoFinanciero(
                        titulo: "Activo Corriente",
                        subtitulo: "Efectivo, cuentas por cobrar, inventario",
                        icono: "dollarsign.circle.fill",
                        color: .blue,
                        valor: $activoCorriente
                    )
 
                    campoFinanciero(
                        titulo: "Pasivo Corriente",
                        subtitulo: "Deudas a corto plazo (< 1 año)",
                        icono: "arrow.down.circle.fill",
                        color: .orange,
                        valor: $pasivoCorriente
                    )
 
                    campoFinanciero(
                        titulo: "Activo Total",
                        subtitulo: "Todos los bienes y derechos",
                        icono: "building.columns.fill",
                        color: .teal,
                        valor: $activoTotal
                    )
 
                    campoFinanciero(
                        titulo: "Pasivo Total",
                        subtitulo: "Todas las deudas y obligaciones",
                        icono: "exclamationmark.circle.fill",
                        color: .red,
                        valor: $pasivoTotal
                    )
 
                    sectionTitle("Resultados")
                        .padding(.top, 8)
 
                    campoFinanciero(
                        titulo: "Ventas Netas",
                        subtitulo: "Ingresos por ventas del período",
                        icono: "chart.line.uptrend.xyaxis",
                        color: .green,
                        valor: $ventasNetas
                    )
 
                    campoFinanciero(
                        titulo: "Utilidad Neta",
                        subtitulo: "Ganancia después de impuestos",
                        icono: "star.circle.fill",
                        color: .purple,
                        valor: $utilidadNeta
                    )
                }
                .padding(.horizontal, 20)
                .padding(.top, 24)
 
                // Botón calcular
                Button(action: calcular) {
                    HStack(spacing: 10) {
                        Image(systemName: "function")
                            .font(.title3.bold())
                        Text("Calcular Indicadores")
                            .font(.headline)
                            .fontWeight(.bold)
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 18)
                    .background(
                        LinearGradient(
                            colors: [Color(hex: "1a237e"), Color(hex: "283593")],
                            startPoint: .leading,
                            endPoint: .trailing
                        )
                    )
                    .foregroundColor(.white)
                    .cornerRadius(16)
                    .shadow(color: Color(hex: "1a237e").opacity(0.4), radius: 10, y: 4)
                }
                .padding(.horizontal, 20)
                .padding(.top, 28)
                .padding(.bottom, 40)
            }
        }
        .background(Color(UIColor.systemGroupedBackground))
        .navigationTitle("")
        .navigationBarHidden(true)
        .alert("Datos inválidos", isPresented: $mostrarError) {
            Button("Entendido", role: .cancel) {}
        } message: {
            Text(mensajeError)
        }
        .navigationDestination(isPresented: $navegarResultados) {
            if let ind = indicadores {
                ResultadosView(indicadores: ind)
            }
        }
    }
 
    // MARK: - Header
 
    var headerView: some View {
        ZStack {
            LinearGradient(
                colors: [Color(hex: "0d1b6e"), Color(hex: "1a237e"), Color(hex: "283593")],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
 
            VStack(spacing: 8) {
                Image(systemName: "chart.bar.xaxis.ascending")
                    .font(.system(size: 44))
                    .foregroundColor(.white.opacity(0.9))
                    .padding(.top, 50)
 
                Text("Análisis Financiero")
                    .font(.title.bold())
                    .foregroundColor(.white)
 
                Text("Empresarial")
                    .font(.title2)
                    .foregroundColor(.white.opacity(0.8))
 
                Text("Ingresa los datos financieros de tu empresa")
                    .font(.subheadline)
                    .foregroundColor(.white.opacity(0.65))
                    .padding(.top, 4)
                    .padding(.bottom, 30)
            }
        }
        .frame(maxWidth: .infinity)
        .frame(height: 220)
    }
 
    // MARK: - Helpers de UI
 
    func sectionTitle(_ titulo: String) -> some View {
        HStack {
            Text(titulo.uppercased())
                .font(.caption.bold())
                .foregroundColor(.secondary)
                .tracking(1.5)
            Spacer()
        }
    }
 
    func campoFinanciero(
        titulo: String,
        subtitulo: String,
        icono: String,
        color: Color,
        valor: Binding<String>
    ) -> some View {
        HStack(spacing: 14) {
            ZStack {
                RoundedRectangle(cornerRadius: 10)
                    .fill(color.opacity(0.12))
                    .frame(width: 42, height: 42)
                Image(systemName: icono)
                    .font(.system(size: 20))
                    .foregroundColor(color)
            }
 
            VStack(alignment: .leading, spacing: 2) {
                Text(titulo)
                    .font(.subheadline.bold())
                    .foregroundColor(.primary)
                Text(subtitulo)
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
 
            Spacer()
 
            TextField("0.00", text: valor)
                .keyboardType(.decimalPad)
                .multilineTextAlignment(.trailing)
                .font(.body.monospacedDigit())
                .foregroundColor(Color(hex: "1a237e"))
                .frame(width: 100)
                .padding(.vertical, 8)
                .padding(.horizontal, 10)
                .background(Color(UIColor.secondarySystemBackground))
                .cornerRadius(8)
        }
        .padding(14)
        .background(Color(UIColor.systemBackground))
        .cornerRadius(14)
        .shadow(color: .black.opacity(0.04), radius: 4, y: 2)
    }
 
    // MARK: - Lógica
 
    func calcular() {
        // Validar que todos los campos tengan valor
        let campos: [(String, String)] = [
            (activoCorriente, "Activo Corriente"),
            (pasivoCorriente, "Pasivo Corriente"),
            (activoTotal, "Activo Total"),
            (pasivoTotal, "Pasivo Total"),
            (ventasNetas, "Ventas Netas"),
            (utilidadNeta, "Utilidad Neta"),
        ]
 
        for (valor, nombre) in campos {
            guard let num = Double(valor.replacingOccurrences(of: ",", with: ".")),
                  num > 0 else {
                mensajeError = "El campo '\(nombre)' debe ser un número mayor a cero."
                mostrarError = true
                return
            }
        }
 
        let ac = Double(activoCorriente.replacingOccurrences(of: ",", with: "."))!
        let pc = Double(pasivoCorriente.replacingOccurrences(of: ",", with: "."))!
        let at = Double(activoTotal.replacingOccurrences(of: ",", with: "."))!
        let pt = Double(pasivoTotal.replacingOccurrences(of: ",", with: "."))!
        let vn = Double(ventasNetas.replacingOccurrences(of: ",", with: "."))!
        let un = Double(utilidadNeta.replacingOccurrences(of: ",", with: "."))!
 
        indicadores = IndicadoresFinancieros(
            activoCorriente: ac,
            pasivoCorriente: pc,
            activoTotal: at,
            pasivoTotal: pt,
            ventasNetas: vn,
            utilidadNeta: un
        )
        navegarResultados = true
    }
}