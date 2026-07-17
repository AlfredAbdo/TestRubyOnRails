class MaterialFormBuilder < ActionView::Helpers::FormBuilder
  def md_submit(label = "Submit", **options)
    @template.tag.send("md-filled-button", label, type: "submit", **options)
  end

  def md_filled_text_field(method, **options)
    current_value = @object.try(method) || @template.params[method]
    input_name = @object_name.present? ? "#{@object_name}[#{method}]" : method

    @template.tag.send(
      "md-filled-text-field",
      label: options[:label] || method.to_s.humanize,
      name: input_name,
      value: current_value,
      **options
    )
  end
end
