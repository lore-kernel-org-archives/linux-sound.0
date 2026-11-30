Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796075002;
	b=ZtOc2kkOpIR5VFn0IG+oUKJnNStOE7ULeyDF5DT1ywF8FVizUViuoeOYfkjqIRJrHaIj
	 x1yQDljeLZ92m7QJmU3NThvoU0tyIGxh4Y/N95zoj921Z1YJQV0EjP9VsaD8qvNe1GQAU
	 9maHl1oITqYalhZ3kvIOYwP3EF7m3c+yejIJcbReP3WNWzf5lwlvU++Fmc6sen6F7SXSi
	 p1dfmcWrrDD08xYvvEz57jVbogeNqqJLe/MsWW9e90e1/vZnHtgnKbgk20Z9XVIZztDUQ
	 OlKPN85JoN5eD+osqJOCZb0LRjfNydJQewnoRvhUpziUtDGH3oUcqMHL5wxe9YYoQ4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796075002;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=+mN/Yk/ELlvsMK9shpeVdbWcvuzZmfyO7SwERZOETxU=;
	b=3zm8kryjuB4p+BVbsRv35sh4+wx+cV5yemhc0H06nACMv18E4SyiGkR8jr2CaIhG0pa4
	 A7zDZqg+sOt9RrFHCzwEo23xYrbj99J+UqgpN0Z7mD3nuQpUGjIKp1xJ/2lOK5OMfUunF
	 jRemrXMgVVP6TB2uFYYA3Cm5tHKeLatx/yVZdUhzkK+SSatiAuGeuY/enlt5P7xajcilV
	 VjNCuzWR3SadNzRtZOqozQDXrReeD5mprtQ0wFIZSinxgRkQBN+0r+jUwfNEobSNxrgtl
	 BDvWkvm9XBbW9DBUYJvmceLJTOrIXurDESFDN8+Nzc8Xy9fbDFGMR67dGKy5PAet1YQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U6VEPKtd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC2EE606A32A;
	Mon, 30 Nov 2026 21:43:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U6VEPKtd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3CA5B1F0092A;
	Mon, 30 Nov 2026 21:43:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796075002;
	bh=+mN/Yk/ELlvsMK9shpeVdbWcvuzZmfyO7SwERZOETxU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=U6VEPKtd01ryFuA3OM25Jzc/cNFV9xFQUh+0D5M3xFTcugrpCgKLwVdrZvcAP03fO
	 RzfZpiq4gEfsi40PbcXtBj3o2/8fevx12zTxYQLGHSPpXy8lxXetUdrRB7dmiXi3z5
	 yY0k3Fv4YVmkEavT+2PX4oJu7Q4n5Fkhhz7mPcKLNCo/ixGpg3KhnrVvOFHLROWuuh
	 A6UNc0Yyclw9vMb7NZB1C6hBV+bdR70/IAvFzLZynsJ4J5LwF8JUwvW+zfrCg1/aXq
	 k50F1NWzOp6UpxgKumH85NqSRUi7RW13IlmVtjivq0vCwcg8KNs7ECstlGvPlspD+f
	 ScLbtAUk2zV8Q==
Message-ID: <sashiko-outbox-242036@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 22/24] arm64: dts: qcom: glymur-crd: add WSA speaker
 protection VI feedback
Reply-To: sashiko-reviews@lists.linux.dev
To: "Srinivas Kandagatla" <srinivas.kandagatla@oss.qualcomm.com>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261130212258.7376-23-srinivas.kandagatla@oss.qualcomm.com>
References: <20261130212258.7376-1-srinivas.kandagatla@oss.qualcomm.com>
 <20261130212258.7376-23-srinivas.kandagatla@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 21:43:21 +0000
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] arm64: dts: qcom: glymur-crd wsa-dai-link sound-dai exceeds
  binding maxItems
--

commit 2a778915dc5bdc63d8e8fc8b3e7d72d6309b53d4
Author: Ravi Hothi <ravi.hothi@oss.qualcomm.com>

arm64: dts: qcom: glymur-crd: add WSA speaker protection VI feedback

This commit adds the WSA8845 V/I sense DAIs, SoundWire VI ports, and WSA
macro VI capture DAIs to the WSA Playback link in glymur-crd.dtsi, and
sets #sound-dai-cells to 1 on the four WSA8845 speaker nodes.

> diff --git a/arch/arm64/boot/dts/qcom/glymur-crd.dtsi b/arch/arm64/boot/d=
ts/qcom/glymur-crd.dtsi
> index 3a9cd5f3ec2b8..8b477df6901a0 100644
> --- a/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
> +++ b/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
> @@ -252,10 +252,16 @@ cpu {
>  			};
> =20
>  			codec {
> -				sound-dai =3D <&left_woofer>, <&left_tweeter>,
> +				sound-dai =3D <&left_woofer 0>, <&left_tweeter 0>,
>  					    <&swr0 0>, <&lpass_wsamacro 0>,
> -					    <&right_woofer>, <&right_tweeter>,
> -					    <&swr3 0>, <&lpass_wsa2macro 0>;
> +					    <&left_woofer 1>, <&left_tweeter 1>,
> +					    <&swr0 12>, <&swr0 13>,
> +					    <&lpass_wsamacro 2>,
> +					    <&right_woofer 0>, <&right_tweeter 0>,
> +					    <&swr3 0>, <&lpass_wsa2macro 0>,
> +					    <&right_woofer 1>, <&right_tweeter 1>,
> +					    <&swr3 12>, <&swr3 13>,
> +					    <&lpass_wsa2macro 2>;
>  			};

[Severity: Low]
Does expanding codec sound-dai to 18 entries cause dtbs_check to fail
against Documentation/devicetree/bindings/sound/qcom,sm8250.yaml?

The sound node uses compatible "qcom,glymur-sndcard", whose binding
schema constrains codec/sound-dai under .*-dai-link$ to maxItems: 8.
Should Documentation/devicetree/bindings/sound/qcom,sm8250.yaml be
updated to raise maxItems to 18?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130212258.7376=
-1-srinivas.kandagatla@oss.qualcomm.com?part=3D22
