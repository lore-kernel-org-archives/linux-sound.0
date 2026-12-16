Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797410593;
	b=oskfwRUEv28KYVd1ShPyiHpdcVNFM8diDV1XQK4FTnQKjdyYDx8HVTtB12AKP8oh/hRS
	 Fd9HkYB4+BcQInpheBQI4chf6BG2RbMhzVFwcGjuzl9KILHAznWvuUWw2kFLEiqkJ2Mzj
	 aeOHxuc/kgXlqCbvCFWBdH/EzekN/dv4m3Zp5dwnOzoe0/J38XjvAsEF9I5ACvy42LjE1
	 l78euwn50POUu4f0V2D1JxtCtYo+o8THVWJJ7tZmxk6ECbwj5udnc7ye4Hx9PM6vloa/u
	 szUMkR45DyGTOhc5CC+bMp8D536/Rp7+hKFimGBdaZ3J1aAyjhST3orgaBtDk/JoIyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797410593;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=R6i9rrHKijkMT9JQcl4sTPDe2gz3fVJ6XfF/vx+2TiI=;
	b=B+iaDa/5VH9srU3jhiIk+0mgQdP7QGPyK1DqC6u8jZ/HZN8BjGfY1nVT+rYdzyIAu8FH
	 m63rOS0caNIfRlXeMTmV+xrhZn5ABo3D9E8/0GoLSG67oLIZqgDr0kXnxlnrp384BVS6B
	 WZtJmt09kiAwB+m3Q+6/fe3uyUqiflXbZkzOcwjZOss/xBRpAvueTOH8PGzLX38y5ot8A
	 M7+k3SIEQTVXYyaEz6TFbJ/ZeWLd29EjE7jB53pdo1lVaPbaQcMnBtrf0zjZZSmaf9LqT
	 GoYV+xSxrUbg+cRQ3FXJNfKFL8QLTsM8ewO2q3NVVglc1JKcbqa51wVy02rWneacqHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a+72Bkvt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBA76606A32E;
	Wed, 16 Dec 2026 08:43:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a+72Bkvt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6FF291F01565;
	Wed, 16 Dec 2026 08:43:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797410593;
	bh=R6i9rrHKijkMT9JQcl4sTPDe2gz3fVJ6XfF/vx+2TiI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=a+72BkvtBoCXCGp0bTLZNd4CDCjyfPSWTAqZtvwpkreSqrRJlE8MCzAIPANIbyt5L
	 Uz158XIHgYpzfc+RWeqT17EjWE2Ew/pfNMitN++cTnFeowsh/vvVCiPby795ytWUaG
	 pVkxhWt6MsPyeRSCnwc4DT6gTHBMxmNBLb7WzRjqpeiTELgL9eMutn9VvTePxXAyvK
	 vuPtLdO8TygY8ZxljuKXXWWW0jS5iU8ZVPyMj2wO9O+lryjQfntfwX0rRqKbHR9rz4
	 bEVAv0etTOfOHaVX004dby/aHKG2jlvlRjpFqXXBEkJyTAYWexw2sk0vFm733vXz/+
	 3SjZwm3vL6cFw==
Message-ID: <sashiko-outbox-272545@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 25/25] arm64: dts: qcom: x1e78100-t14s: add WSA
 speaker protection VI feedback
Reply-To: sashiko-reviews@lists.linux.dev
To: "Srinivas Kandagatla" <srinivas.kandagatla@oss.qualcomm.com>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261216080323.19893-26-srinivas.kandagatla@oss.qualcomm.com>
References: <20261216080323.19893-1-srinivas.kandagatla@oss.qualcomm.com>
 <20261216080323.19893-26-srinivas.kandagatla@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 08:43:13 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] arm64: dts: qcom: x1e78100-t14s: duplicate swr0 capture DAIs
  leak m_rt_count
- [Low] arm64: dts: qcom: x1e78100-t14s: off-by-one swr0 VI capture DAI
  indices
- [Low] arm64: dts: qcom: x1e78100-t14s: wsa-dai-link sound-dai exceeds
  maxItems
--

commit e5a66244cd11d645394e1c9eba7bb4bdd2fee092
Author: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>

arm64: dts: qcom: x1e78100-t14s: add WSA speaker protection VI feedback

This commit adds the WSA8845 V/I sense DAIs, SoundWire VI ports, and WSA
macro VI capture DAI to the WSA Playback link in the ThinkPad T14s Gen 6
devicetree, and sets #sound-dai-cells to 1 on both speaker nodes.

> diff --git a/arch/arm64/boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s.dtsi =
b/arch/arm64/boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s.dtsi
> index 93c7e3a02041c..2242bbe59d94e 100644
> --- a/arch/arm64/boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s.dtsi
> +++ b/arch/arm64/boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s.dtsi
> @@ -478,7 +478,11 @@ cpu {
>  			};
> =20
>  			codec {
> -				sound-dai =3D <&left_spkr>, <&right_spkr>, <&swr0 0>, <&lpass_wsamac=
ro 0>;
> +				sound-dai =3D <&left_spkr 0>, <&right_spkr 0>,
> +					    <&swr0 0>, <&lpass_wsamacro 0>,
> +					    <&left_spkr 1>, <&right_spkr 1>,
> +					    <&swr0 10>, <&swr0 11>,
> +					    <&lpass_wsamacro 2>;
>  			};
> =20
>  			platform {

[Severity: Medium]
Does listing two swr0 capture DAIs (<&swr0 10> and <&swr0 11>) leak
stream->m_rt_count and break playback?

qcom_swrm_stream_alloc_ports() already allocates all mapped master ports
across all slaves on ctrl->bus in one sdw_stream_add_master() call, so
playback only lists <&swr0 0>.  With two swr0 capture DAIs, both share one
capture sdw_stream_runtime and call sdw_stream_add_master() twice.

When VISENSE Switch is off on both speakers (the default after probe),
both calls pass num_ports =3D 0 and leave m_rt->port_list empty.  The second
call then sees !sdw_master_port_allocated(m_rt) and increments
stream->m_rt_count a second time, while hw_free only decrements it once.

Once stream->m_rt_count reaches bus->hw_sync_min_links (3 on
qcom,soundwire-v2.0.0), sdw_bank_switch() enters multi_link mode and calls
sdw_transfer_defer(), failing with -ENOTSUPP because qcom_swrm_ops lacks
xfer_msg_defer.  Using a single swr0 capture DAI avoids the leak.

[Severity: Low]
Are the swr0 capture DAI indices (<&swr0 10> and <&swr0 11>) off by one?

qcom_swrm_register_dais() registers 0-based DAIs (0..8 playback for the 9
dout ports, 9..12 capture for the 4 din ports in hamoa.dtsi), while
qcom_swrm_get_port_config() maps index i to 1-based master port i + 1.

Passing 1-based master port numbers 10 and 11 binds SDW Pin10 (port 11)
and SDW Pin11 (unconfigured port 12, set to 0xff in hamoa.dtsi) while
skipping SDW Pin9 (port 10), mixing 0-based and 1-based indexing in
sound-dai.  Replacing both with a single <&swr0 9> matches <&swr0 0>.

[Severity: Low]
Does expanding wsa-dai-link's codec sound-dai to 9 entries fail dtbs_check?

Documentation/devicetree/bindings/sound/qcom,sm8250.yaml limits codec
sound-dai to maxItems: 8 for qcom,x1e80100-sndcard, breaking dtbs_check on
both ThinkPad T14s DTBs.  Dropping the duplicate swr0 capture DAI brings
the count back to 8.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216080323.1989=
3-1-srinivas.kandagatla@oss.qualcomm.com?part=3D25
