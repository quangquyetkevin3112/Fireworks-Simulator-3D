Shader "Shader Graphs/FireShader" {
	Properties {
		[NoScaleOffset] _Mask ("Mask", 2D) = "white" {}
		_TwirlStrength ("TwirlStrength", Float) = 5
		_TwirlOffsetSpeed ("TwirlOffsetSpeed", Float) = 0.5
		_DistortionStrenght ("DistortionStrenght", Float) = 0.1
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