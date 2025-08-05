Shader "Shader Graphs/ChristmasAssets_Atlas_Shader" {
	Properties {
		_LightIntensity ("LightIntensity", Float) = 1
		[NoScaleOffset] _SampleTexture2D_e90b19ec57924a25b94bf1aa0a200ab3_Texture_1_Texture2D ("Texture2D", 2D) = "white" {}
		[NoScaleOffset] _SampleTexture2D_f8c152b712514bfb9bc3bcc9b92f60da_Texture_1_Texture2D ("Texture2D", 2D) = "white" {}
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