//
//  ResultadosView.swift
//  AnalisisFinanciero
//
//  Created by Jheremy Delgado on 19/05/26.
//


import SwiftUI
 
struct ResultadosView: View {
    let indicadores: IndicadoresFinancieros
    @Environment(\.dismiss) var dismiss
 
    var body: some View {
        ScrollView {
            VStack(spacing: 0) {
 
                // Header
                resultadosHeader
 
                VStack(spacing: 16) {
                    sectionTitle("Liquidez")
 
                    tarjetaIndicador(
                        titulo: "Liquidez Corriente",
                        formula: "Activo Corriente ÷ Pasivo Corriente",
                        valor: String(format: "%.2f", indicadores.liquidezCorriente),
                        unidad: "veces",
                        interpretacion: indicadores.interpretacionLiquidez,
                        color: colorLiquidez,
                        icono: "drop.fill"
                    )
 
                    tarjetaIndicador(
                        titulo: "Capital de Trabajo",
                        formula: "Activo Corriente − Pasivo Corriente",
                        valor: formatMoneda(indicadores.capitalDeTrabajo),
                        unidad: "",
                        interpretacion: indicadores.interpretacionCapitalTrabajo,
                        color: colorCapital,
                        icono: "briefcase.fill"
                    )
 
                    sectionTitle("Endeudamiento")
                        .padding(.top, 8)
 
                    tarjetaIndicador(
                        titulo: "Nivel de Endeudamiento",
                        formula: "(Pasivo Total ÷ Activo Total) × 100",
                        valor: String(format: "%.1f", indicadores.nivelEndeudamiento),
                        unidad: "%",
                        interpretacion: indicadores.interpretacionEndeudamiento,
                        color: colorEndeudamiento,
                        icono: "percent"
                    )
 
                    sectionTitle("Rentabilidad")
                        .padding(.top, 8)
 
                    tarjetaIndicador(
                        titulo: "Margen de Utilidad Neta",
                        formula: "(Utilidad Neta ÷ Ventas Netas) × 100",
                        valor: String(format: "%.1f", indicadores.margenUtilidadNeta),
                        unidad: "%",
                        interpretacion: indicadores.interpretacionMargenNeto,
                        color: colorMargen,
                        icono: "chart.pie.fill"
                    )
 
                    tarjetaIndicador(
                        titulo: "ROA",
                        formula: "(Utilidad Neta ÷ Activo Total) × 100",
                        valor: String(format: "%.1f", indicadores.roa),
                        unidad: "%",
                        interpretacion: indicadores.interpretacionROA,
                        color: colorROA,
                        icono: "star.fill"
                    )
 
                    // Resumen
                    resumenView
                        .padding(.top, 8)
 
                }
                .padding(.horizontal, 20)
                .padding(.top, 24)
                .padding(.bottom, 40)
            }
        }
        .background(Color(UIColor.systemGroupedBackground))
        .navigationTitle("Resultados")
        .navigationBarTitleDisplayMode(.inline)
        .navigationBarBackButtonHidden(false)
    }
 
    // MARK: - Header
 
    var resultadosHeader: some View {
        ZStack {
            LinearGradient(
                colors: [Color(hex: "1b5e20"), Color(hex: "2e7d32"), Color(hex: "388e3c")],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            VStack(spacing: 6) {
                Image(systemName: "checkmark.seal.fill")
                    .font(.system(size: 40))
                    .foregroundColor(.white.opacity(0.9))
                    .padding(.top, 30)
 
                Text("Indicadores Calculados")
                    .font(.title2.bold())
                    .foregroundColor(.white)
 
                Text("Análisis financiero completado")
                    .font(.subheadline)
                    .foregroundColor(.white.opacity(0.75))
                    .padding(.bottom, 24)
            }
        }
        .frame(maxWidth: .infinity)
        .frame(height: 160)
    }
 
    // MARK: - Tarjeta de indicador
 
    func tarjetaIndicador(
        titulo: String,
        formula: String,
        valor: String,
        unidad: String,
        interpretacion: String,
        color: Color,
        icono: String
    ) -> some View {
        VStack(spacing: 0) {
            // Encabezado de la tarjeta
            HStack {
                ZStack {
                    RoundedRectangle(cornerRadius: 10)
                        .fill(color.opacity(0.15))
                        .frame(width: 40, height: 40)
                    Image(systemName: icono)
                        .font(.system(size: 18))
                        .foregroundColor(color)
                }
 
                VStack(alignment: .leading, spacing: 2) {
                    Text(titulo)
                        .font(.subheadline.bold())
                        .foregroundColor(.primary)
                    Text(formula)
                        .font(.caption2)
                        .foregroundColor(.secondary)
                        .italic()
                }
 
                Spacer()
 
                // Valor
                HStack(alignment: .firstTextBaseline, spacing: 2) {
                    Text(valor)
                        .font(.title3.bold().monospacedDigit())
                        .foregroundColor(color)
                    if !unidad.isEmpty {
                        Text(unidad)
                            .font(.caption.bold())
                            .foregroundColor(color.opacity(0.7))
                    }
                }
            }
            .padding(14)
 
            Divider()
                .padding(.horizontal, 14)
 
            // Interpretación
            HStack(alignment: .top, spacing: 8) {
                Text(interpretacion)
                    .font(.subheadline)
                    .foregroundColor(.primary.opacity(0.85))
                    .fixedSize(horizontal: false, vertical: true)
                Spacer()
            }
            .padding(14)
            .background(color.opacity(0.04))
        }
        .background(Color(UIColor.systemBackground))
        .cornerRadius(14)
        .overlay(
            RoundedRectangle(cornerRadius: 14)
                .stroke(color.opacity(0.2), lineWidth: 1)
        )
        .shadow(color: .black.opacity(0.05), radius: 5, y: 2)
    }
 
    // MARK: - Resumen general
 
    var resumenView: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Image(systemName: "doc.text.magnifyingglass")
                    .foregroundColor(Color(hex: "1a237e"))
                Text("Resumen General")
                    .font(.headline.bold())
                    .foregroundColor(Color(hex: "1a237e"))
            }
 
            Divider()
 
            filaResumen(
                label: "Liquidez Corriente",
                valor: String(format: "%.2f x", indicadores.liquidezCorriente),
                estado: indicadores.liquidezCorriente > 1 ? .bueno : .malo
            )
            filaResumen(
                label: "Capital de Trabajo",
                valor: formatMoneda(indicadores.capitalDeTrabajo),
                estado: indicadores.capitalDeTrabajo > 0 ? .bueno : .malo
            )
            filaResumen(
                label: "Endeudamiento",
                valor: String(format: "%.1f%%", indicadores.nivelEndeudamiento),
                estado: indicadores.nivelEndeudamiento <= 70 ? .bueno : .malo
            )
            filaResumen(
                label: "Margen Neto",
                valor: String(format: "%.1f%%", indicadores.margenUtilidadNeta),
                estado: indicadores.margenUtilidadNeta >= 5 ? .bueno : .malo
            )
            filaResumen(
                label: "ROA",
                valor: String(format: "%.1f%%", indicadores.roa),
                estado: indicadores.roa >= 5 ? .bueno : .malo
            )
        }
        .padding(16)
        .background(Color(UIColor.systemBackground))
        .cornerRadius(14)
        .shadow(color: .black.opacity(0.05), radius: 5, y: 2)
    }
 
    enum Estado { case bueno, regular, malo }
 
    func filaResumen(label: String, valor: String, estado: Estado) -> some View {
        HStack {
            Image(systemName: estado == .bueno ? "checkmark.circle.fill" : "xmark.circle.fill")
                .foregroundColor(estado == .bueno ? .green : .red)
                .font(.system(size: 16))
            Text(label)
                .font(.subheadline)
                .foregroundColor(.secondary)
            Spacer()
            Text(valor)
                .font(.subheadline.bold().monospacedDigit())
                .foregroundColor(.primary)
        }
    }
 
    // MARK: - Helpers de color
 
    var colorLiquidez: Color {
        indicadores.liquidezCorriente > 1 ? .green : .red
    }
 
    var colorCapital: Color {
        indicadores.capitalDeTrabajo > 0 ? .blue : .red
    }
 
    var colorEndeudamiento: Color {
        indicadores.nivelEndeudamiento <= 70 ? .teal : .red
    }
 
    var colorMargen: Color {
        indicadores.margenUtilidadNeta >= 5 ? .purple : .orange
    }
 
    var colorROA: Color {
        indicadores.roa >= 5 ? .indigo : .orange
    }
 
    // MARK: - Helpers
 
    func formatMoneda(_ valor: Double) -> String {
        let formatter = NumberFormatter()
        formatter.numberStyle = .decimal
        formatter.groupingSeparator = ","
        formatter.maximumFractionDigits = 2
        formatter.minimumFractionDigits = 2
        let prefix = valor < 0 ? "-$" : "$"
        return prefix + (formatter.string(from: NSNumber(value: abs(valor))) ?? "0.00")
    }
 
    func sectionTitle(_ titulo: String) -> some View {
        HStack {
            Text(titulo.uppercased())
                .font(.caption.bold())
                .foregroundColor(.secondary)
                .tracking(1.5)
            Spacer()
        }
    }
}