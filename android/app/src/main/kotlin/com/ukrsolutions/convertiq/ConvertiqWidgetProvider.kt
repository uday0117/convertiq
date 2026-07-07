package com.ukrsolutions.convertiq

import android.appwidget.AppWidgetManager
import android.content.Context
import android.content.SharedPreferences
import android.widget.RemoteViews
import es.antonborri.home_widget.HomeWidgetProvider

class ConvertiqWidgetProvider : HomeWidgetProvider() {
    override fun onUpdate(
        context: Context,
        appWidgetManager: AppWidgetManager,
        appWidgetIds: IntArray,
        widgetData: SharedPreferences,
    ) {
        appWidgetIds.forEach { widgetId ->
            val from = widgetData.getString("from_currency", "USD") ?: "USD"
            val to = widgetData.getString("to_currency", "EUR") ?: "EUR"
            val amount = widgetData.getString("amount", "1") ?: "1"
            val converted = widgetData.getString("converted_amount", "—") ?: "—"
            val rate = widgetData.getString("rate", "—") ?: "—"
            val updatedAt = widgetData.getString("updated_at", "") ?: ""

            val views = RemoteViews(context.packageName, R.layout.convertiq_widget).apply {
                setTextViewText(R.id.widget_pair, "$from → $to")
                setTextViewText(R.id.widget_amount, amount)
                setTextViewText(R.id.widget_converted, converted)
                setTextViewText(R.id.widget_rate, "1 $from = $rate $to")
                setTextViewText(R.id.widget_updated, updatedAt)
            }

            appWidgetManager.updateAppWidget(widgetId, views)
        }
    }
}
