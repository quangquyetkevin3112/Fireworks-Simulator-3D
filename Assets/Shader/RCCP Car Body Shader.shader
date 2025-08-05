Shader "RCCP Car Body Shader" {
	Properties {
		_MainTex ("Diffuse Texture", 2D) = "white" {}
		_DiffuseColor ("Diffuse Color", Vector) = (1,1,1,1)
		_MetallicIntensity ("Metallic Intensity", Range(0, 1)) = 0.5
		_SmoothnessIntensity ("Smoothness Intensity", Range(0, 1.5)) = 0.925
		[Normal] _NormalMap ("Normal Map", 2D) = "bump" {}
		_NormalMapIntensity ("Normal Map Intensity", Range(0, 1)) = 0.5
		_Flakes ("Flakes", 2D) = "white" {}
		_FlakesIntensity ("Flakes Intensity", Range(0, 2)) = 1.75
		_FlakesRimPower ("Flakes Rim Power", Range(0, 1)) = 0.75
		_FlakesPower ("Flakes Power", Range(0, 10)) = 6
		_FresnelColor ("Fresnel Color", Vector) = (1,0,0,1)
		_FresnelPower ("Fresnel Power", Range(0, 1)) = 0.35
		_CloudsReflection ("Clouds Reflection", 2D) = "white" {}
		_CloudsSpeed ("Clouds Speed", Range(0, 1)) = 0.02
		_CloudsIntensity ("Clouds Intensity", Range(0, 1)) = 0
		_CloudsTiling ("Clouds Tiling", Range(0, 10)) = 1
		_Specular ("Specular", 2D) = "white" {}
		[HideInInspector] _texcoord ("", 2D) = "white" {}
		[HideInInspector] __dirty ("", Float) = 1
	}
	//DummyShaderTextExporter
	SubShader{
		Tags { "RenderType"="Opaque" }
		LOD 200
		CGPROGRAM
#pragma surface surf Standard
#pragma target 3.0

		sampler2D _MainTex;
		struct Input
		{
			float2 uv_MainTex;
		};

		void surf(Input IN, inout SurfaceOutputStandard o)
		{
			fixed4 c = tex2D(_MainTex, IN.uv_MainTex);
			o.Albedo = c.rgb;
			o.Alpha = c.a;
		}
		ENDCG
	}
	Fallback "Diffuse"
	//CustomEditor "ASEMaterialInspector"
}