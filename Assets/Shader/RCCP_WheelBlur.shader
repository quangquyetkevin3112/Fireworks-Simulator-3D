Shader "RCCP_WheelBlur" {
	Properties {
		_WheelBlurTexture ("Wheel Blur Texture", 2D) = "white" {}
		_BlurIntensity ("Blur Intensity", Range(0, 1)) = 1
		_RimColor ("Rim Color", Vector) = (1,1,1,1)
		_Metallic ("Metallic", Range(0, 1)) = 0
		_Smoothness ("Smoothness", Range(0, 1)) = 0
		[Normal] _NormalMap ("NormalMap", 2D) = "white" {}
		_NormalMapIntensity ("NormalMapIntensity", Range(0, 1)) = 0
		[HideInInspector] _texcoord ("", 2D) = "white" {}
		[HideInInspector] __dirty ("", Float) = 1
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
	Fallback "Diffuse"
	//CustomEditor "ASEMaterialInspector"
}