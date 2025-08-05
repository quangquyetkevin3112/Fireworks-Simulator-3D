Shader "Shader Graphs/ChristmasLights" {
	Properties {
		_Speed ("Speed", Float) = 0.5
		[HDR] _LightColor_1 ("LightColor_1", Vector) = (1,0.2745098,0.3921569,1)
		[HDR] _LightColor_2 ("LightColor_2", Vector) = (1,0.9490197,0.4078432,1)
		[HDR] _LightColor_3 ("LightColor_3", Vector) = (0.172549,1,0.2862745,1)
		[NoScaleOffset] _Map ("Map", 2D) = "white" {}
		[NoScaleOffset] _SampleTexture2D_4addb778fb8548b0af5c09636308e4eb_Texture_1_Texture2D ("Texture2D", 2D) = "white" {}
		[HideInInspector] _BUILTIN_QueueOffset ("Float", Float) = 0
		[HideInInspector] _BUILTIN_QueueControl ("Float", Float) = -1
	}
	//DummyShaderTextExporter
	SubShader{
		Tags { "RenderType" = "Opaque" }
		LOD 200
		CGPROGRAM
#pragma surface surf Standard
#pragma target 3.0

		struct Input
		{
			float2 uv_MainTex;
		};

		void surf(Input IN, inout SurfaceOutputStandard o)
		{
			o.Albedo = 1;
		}
		ENDCG
	}
	Fallback "Hidden/Shader Graph/FallbackError"
	//CustomEditor "UnityEditor.ShaderGraph.GenericShaderGraphMaterialGUI"
}