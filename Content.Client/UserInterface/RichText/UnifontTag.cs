using Robust.Shared.Utility;
using System.Collections.Generic;
using Robust.Client.Graphics;
using Robust.Client.ResourceManagement;
using Robust.Client.UserInterface.RichText;
using Robust.Shared.IoC;
using Content.Client.Resources;

namespace Content.Client.UserInterface.RichText;

public sealed class UnifontTag : IMarkupTag
{
    public const int DefaultSize = 12;

    [Dependency] private readonly IResourceCache _resourceCache = default!;

    public string Name => "unifont";

    public void PushDrawContext(MarkupNode node, MarkupDrawingContext context)
    {
        var size = DefaultSize;

        if (context.Font.TryPeek(out var previousFont))
        {
            switch (previousFont)
            {
                case VectorFont vectorFont:
                    size = vectorFont.Size;
                    break;
                case StackedFont stackedFont:
                    if (stackedFont.Stack.Length > 0 && stackedFont.Stack[0] is VectorFont stackVectorFont)
                        size = stackVectorFont.Size;
                    break;
            }
        }

        if (node.Attributes.TryGetValue("size", out var sizeParameter))
            size = (int) (sizeParameter.LongValue ?? size);

        var font = _resourceCache.GetFont(
            new[]
            {
                "/Fonts/NotoSans/NotoSans-Regular.ttf",
                "/Fonts/unifont-17.0.03.otf",
            },
            size);

        context.Font.Push(font);
    }

    public void PopDrawContext(MarkupNode node, MarkupDrawingContext context)
    {
        context.Font.Pop();
    }
}