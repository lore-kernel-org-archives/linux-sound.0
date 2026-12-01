Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796131805;
	b=EsRUiRulYU/6ya2swMQoSSn6SDA/grVMRF1wUDlyqpzR/R7Q7fnwD/jadWzu73DZ9B/Z
	 hElhpASbf/byrYMtSHTtQgBx8HUsQPDIC7gi1HAC6bIY8sm7ygv3bZcsAzrnku+QNISFQ
	 6AcaZS1AVk81TbWSynzxWqwSxzW7sRFC67esRa2TGX5d1pBO5OwCNuARQE5icIrcueGyk
	 3cLwGqd6siz002HY0KlqxC5AtR+/HcxAi0upV6QifEPL0dEN6qwU0Sa7nPcTse99ECUKe
	 NmkwQRB35e0H/fehKEBB+XH/yyhe4qcYApVZMCCam79oBWm57MOzG+P35FjDLMmBO7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796131805;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=nQoD//8bQNfhV6eMumFUPH4SoqMHGveiioaSDaySCA8=;
	b=e8PHCmEjS/tvYsjFZy7xGuKdrYycOcaI18ciGi5nkjg/SKh+SWE0uUppuIqfboiENhuB
	 AX43JkUbMZLiByOPiwoB5r7OrmWDSkhCC54ip4flatNWK38SkRBGAclz1Aw01rqi8T3lb
	 5S2WGLxxFQZwGYCguQ6Zr8fkVRE6zXnfEuYZnaAIo5TLV3DaL0LJhND7wthip0vkexPgJ
	 fVytIX9yqcpi1Wy4Co2pW/kPSphV+7S8mMq1OnD3zuWE3EsDI5xv6/5AfsxfGUC8OxRz5
	 11pHWKwbwUbL3r74X6843/OIlKME1om9jD2rVvLWDcBqcbUHKWSFeG73/yQ5lUqctJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KaA30DlW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD991606A327;
	Tue,  1 Dec 2026 13:30:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KaA30DlW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 75F161F0089B;
	Tue,  1 Dec 2026 13:30:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796131805;
	bh=nQoD//8bQNfhV6eMumFUPH4SoqMHGveiioaSDaySCA8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KaA30DlWlwtD4XgPP0NeNkQcI5WLWHv9MLdIH5vPIsmDY4yJb0Q2tzDhEdmjJXSUc
	 5Jckq7UVUGhiahTdYUQHcd0EAK8CtFGs5lZE4KhChgXSsT5kX+nCRb/gvay2pTJA7M
	 5l99ti9rZDJqMB/ad4SNt1P9c1oIYIF6u8UXa+xwm2XsvpA1JvY/1AEKKtdBZtmMYp
	 jx82ilRlko/3Yj9W/NxFK9NmkwFDFO/Q+JNxM0usjlM1Gta2k1h7aVOI9qj6MM2m6D
	 h9oBtg9b8Gi7N8zgSgfQ0SjMcW8pVWlFbCiHpOd3OHUazKNrXjXL8vr4LcIwii8l7D
	 1wPo3F+MsM7oQ==
Message-ID: <sashiko-outbox-243402@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 23/24] arm64: dts: qcom: mahua-t14s: add WSA speaker
 protection VI feedback
Reply-To: sashiko-reviews@lists.linux.dev
To: "Srinivas Kandagatla" <srinivas.kandagatla@oss.qualcomm.com>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261201124753.196748-24-srinivas.kandagatla@oss.qualcomm.com>
References: <20261201124753.196748-1-srinivas.kandagatla@oss.qualcomm.com>
 <20261201124753.196748-24-srinivas.kandagatla@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 13:30:05 +0000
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
- [Low] arm64: dts: qcom: mahua-t14s: wsa-dai-link codec sound-dai
  exceeds maxItems 8
--

commit 3882118a6e67841f11f5957bcb7aa4ae37c14aa3
Author: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>

arm64: dts: qcom: mahua-t14s: add WSA speaker protection VI feedback

This commit adds the WSA8845 speaker V/I sense DAIs, SoundWire VI ports,
and the WSA macro VI capture DAI to the WSA playback DAI link on Lenovo
ThinkPad T14s Gen 7, and updates the speaker nodes to use
#sound-dai-cells =3D <1>.

> diff --git a/arch/arm64/boot/dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd=
.dts b/arch/arm64/boot/dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dts
> index 26d6d8285e040..35419545d7156 100644
> --- a/arch/arm64/boot/dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dts
> +++ b/arch/arm64/boot/dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dts
> @@ -269,8 +269,11 @@ cpu {
>  			};
> =20
>  			codec {
> -				sound-dai =3D <&left_spkr>, <&right_spkr>,
> -					    <&swr0 0>, <&lpass_wsamacro 0>;
> +				sound-dai =3D <&left_spkr 0>, <&right_spkr 0>,
> +					    <&swr0 0>, <&lpass_wsamacro 0>,
> +					    <&left_spkr 1>, <&right_spkr 1>,
> +					    <&swr0 12>, <&swr0 13>,
> +					    <&lpass_wsamacro 2>;
>  			};

[Severity: Low]
Does adding 9 entries to codec/sound-dai here cause a dtbs_check schema
validation failure?  The sound node uses compatible =3D "qcom,glymur-sndcar=
d",
and Documentation/devicetree/bindings/sound/qcom,sm8250.yaml currently sets
maxItems: 8 on codec/sound-dai.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201124753.1967=
48-1-srinivas.kandagatla@oss.qualcomm.com?part=3D23
