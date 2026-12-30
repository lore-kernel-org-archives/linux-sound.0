Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798620254;
	b=MRdoblkcGRelErLzqMOQN7T7JLZuFUfL0fzyiJIYU4AzpC0gYOWVz6okp1QCTXAZ+1JJ
	 NMlwnS961Zwu1xXg9ufNyvWgLYBVT0x/D3a2NybVpjHghddDB6xMsj16eLdNPiqzPvM5m
	 A27CJ8sA3qe7djKpBzbv1j/IeYtTsAVkSiCfTcAX3zfrnuCzuMu/iS8h2M8ryvWZdmDTH
	 1qe8in6L1nJhUTDehFRUgAYfLCPRZV0VKL7u5S1YQ1Y471tmW/Iwzc0gj1LgUtRScJhql
	 zxDojDHG5CDp2IiuiO7tO7ds0kNjB5xwWejzhfWIwqn8aYAtmn/CrTUoxq+UQYT+GBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798620254;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=Bqsk7DcVkhChrT33o/qLQv/7jcKNapvpw5BfOj+O8AM=;
	b=Yjp4FICARYRXrH1DOV5XKX0Sc5y99VQOfxwovMNT6IKIV8dN3TxojqvyuSntQ+8sjqsB
	 4AzjjzXv9prN0eZxgPPbGha2mO97B4b1NEzDCD5P6QiKbBhOV2F8g2QCRhsmikjwUaQlP
	 BxeAzpdNsjRzELUpE2Hz5ccAxzC6xWh3umdpcIvugJlqk3KOaVsGORhIy404HfmksigWS
	 +DRg4epWwKmkdcW3mgIjAelygWlrxY3n4rVlxO4spzwmQ1jXea7a7wNDlHqJ8qY2+F/t2
	 cIf5N/7ssO4xCsxplEh1FHUKi4GWnME9FP/yDDa5fyK9oTyr3FP8SlQ2SI7fFAWpP5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mbcnw7m7;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1FA5606A68E
	for <linux-sound@vger.kernel.org>; Wed, 30 Dec 2026 08:44:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1FA5606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mbcnw7m7
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bd8d604435so62355385e9.3
        for <linux-sound@vger.kernel.org>; Wed, 30 Dec 2026 00:44:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798620252; x=1799225052; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Bqsk7DcVkhChrT33o/qLQv/7jcKNapvpw5BfOj+O8AM=;
        b=mbcnw7m7AtuK+moVd4pYHceHI/6CebWnlskPKoTNRkcIjOzKDnbz4m55uv6Sv8HQG6
         lENHf9i68YGp8z/lLrtp7NiLCLPQaEbh9vdmD7AM2AiaOj/8It2s8FsQV3fLNqoVerzT
         rWB+lIoNPtJ1/1W7cvr+/tetLhJpnFBmFE6STiCS3sBhorztYS0XVYZRtdrXFYJFAFr5
         uawlkB9nj9WW67ewg9ot5Nn4YNaaWvEWHn/WvHtRN+GSKajEF6ChXqvIHdoYY2HbTTVJ
         kRDy5D/V6SGbYUqdpUR+PwKurefesRnRjeTmTxKV5DHPjXrKr54uh6WIT36j/bVJ6icE
         8IBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798620252; x=1799225052;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Bqsk7DcVkhChrT33o/qLQv/7jcKNapvpw5BfOj+O8AM=;
        b=TzfPcyZwVV/l7sL9QiiognqDbk2i9lv5hTkONE6On29LBWVVaCeL3NJhb7fP5C5Te4
         jV9Fg6Uf5omWmEWeEGlNecwHn4eJNa0bAxcv3xGJN+GzqD5d2AvfuQYNAhi44jkhCYWE
         DNsHyAWUtQNxiOkcv5h+GR/+fhCnMyOcs1OqzrIoTVbrFHneEHYleZiQZSsoKw546ufL
         ru022yFYcTqRnHE/CO40Gstx0/3EoycYwTvzc4WXYW0zuxfcTwhsCLpVVHIBROCN7i47
         VSusYGcEbx0fUb7yZLbyBB7cYXOfjAn6ZT00//bCRxoqSRFwBBkU5vsRq8S4YC79mgfy
         fj0A==
X-Gm-Message-State: AB4q+uGHBqzaeOK41/TfeO6J1YwqpNLf6EFUZX3MtHzXw7FCx9AjwYH3
	pMKsUynI+Q1bS+kbV/9uKlTCDx4Bbo0anh0Cytpay6iqzE10a59dft+n
X-Gm-Gg: AZFdTZdHahiEYRgQvbGKzGGjw0fMFxE1HB7A9RXfYu4l474FVHAFt7XYpht5A/vk/Ii
	eaWuS2RBQ6it0e+jIni8I+mzbyUKrpqvcA4KCI2U66Dsm/J/YWXwkf9alGfc+lXemIbKYUSyKDV
	XFHeiudgtkIqwdtJ6vwWd3jYQyZIKrJFQr2SJ+HoUuHEqlR8QuK6ZEVuKDF4ftGAa7zWH0PKB72
	HFNpuGf6cjPcRyC/lMRBWPosOK53OYdb9kP3PhRq+dh7Ven7DzQ6TGdUH1qEBaQdgMXILO/eEJT
	D6mdXgibIf1hq7c6+TRowSwNvFLY0LH2XPVCOKeXUFkWIGiHraUWcDDjBwxDaHH2X6MxDZJhVPN
	yKQOOSrhhWRV4YJfngmkhhSthNYnPrl9ykawcRkgM5NnGMq2MSjPv1FgrNBO3lE64UPtOTvY6i+
	E5sYOv5+vCR3nAupmy/mk2WEyKhe4+gz1L7mSSyY3akV+gOglAJLKwlJWXI0gjOLhlMqKp/I1iT
	RvB9CP4Nvw3w5RrO6FNNUpeT+h4brUrZctFQVNY0LPzTFvIn5wohaCG+8ldshmO44SHFwpkVt7H
	+bTq9LJSvIR0VuWqlzkDUxDWDMsCzlw3z219pmz7FtPC/NmnUmRhag==
X-Received: by 2002:a05:600c:1d83:b0:4bd:813f:558a with SMTP id 5b1f17b1804b1-4bdcf8c0766mr398041615e9.13.1798620252249;
        Wed, 30 Dec 2026 00:44:12 -0800 (PST)
Received: from [127.0.1.1] ([2001:861:3201:3d10:5f3f:9d9e:f00:5c36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb102b098sm693728185e9.7.2026.12.30.00.44.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 00:44:11 -0800 (PST)
From: Gary Bisson <bisson.gary@gmail.com>
Date: Wed, 30 Dec 2026 09:44:06 +0100
Subject: [PATCH v2 3/3] arm64: dts: mediatek: tungsten-smarc: add audio
 support
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261230-mtkaudio-v2-3-ebe7539ac293@gmail.com>
References: <20261230-mtkaudio-v2-0-ebe7539ac293@gmail.com>
In-Reply-To: <20261230-mtkaudio-v2-0-ebe7539ac293@gmail.com>
To: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Alexandre Mergnat <amergnat@baylibre.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Trevor Wu <trevor.wu@mediatek.com>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 devicetree@vger.kernel.org, Gary Bisson <bisson.gary@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798620249; l=2445;
 i=bisson.gary@gmail.com; s=20251201; h=from:subject:message-id;
 bh=II4qNQ10CZTShEp2c9dAn0HLfQQ3jlqlJj+TKsGd0n8=;
 b=2sjyw2GIvuD6oCg4OpOdPhKJ9JULpLU9PVdn6K7x/p6/cosE649R6usRzUKT0lzogLeFJ4ORF
 joCWgVR8oqLCiTLOPATmIQNSYyq1A+Ykb7bREZ86ekHVxkpf1A4ljbt
X-Developer-Key: i=bisson.gary@gmail.com; a=ed25519;
 pk=eaOrLwovHUZBMoLbrx+L1ppj+AH+TfgxkVhIEyrhkeE=

The Tungsten510 and Tungsten700 SMARC modules have a WM8962 codec on
I2S. The codec and audio front-end are already described, but there is no
sound card to tie them together.

Add it, with analog playback and capture through the WM8962 and playback
over HDMI. Capture shares the bit and word clocks of the playback
interface, so set up ETDM2_IN to work with ETDM1_OUT.

Enable the adsp as the soundcard wouldn't probe without it.

Signed-off-by: Gary Bisson <bisson.gary@gmail.com>
---
 .../boot/dts/mediatek/mt8390-tungsten-smarc.dtsi   | 51 +++++++++++++++++++++-
 1 file changed, 50 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/mediatek/mt8390-tungsten-smarc.dtsi b/arch/arm64/boot/dts/mediatek/mt8390-tungsten-smarc.dtsi
index f2ad9265be31..dd65911c9547 100644
--- a/arch/arm64/boot/dts/mediatek/mt8390-tungsten-smarc.dtsi
+++ b/arch/arm64/boot/dts/mediatek/mt8390-tungsten-smarc.dtsi
@@ -233,6 +233,9 @@ &adsp {
 
 &afe {
 	memory-region = <&afe_dma_mem>;
+	mediatek,etdm-out1-multi-pin-mode;
+	mediatek,etdm-in2-multi-pin-mode;
+	mediatek,etdm-in2-cowork-source = <2>;
 	status = "okay";
 };
 
@@ -541,9 +544,10 @@ hd3ss3220_out_ep: endpoint {
 };
 
 &i2c_mux_gp_2 {
-	codec@1a {
+	wm8962: codec@1a {
 		compatible = "wlf,wm8962";
 		reg = <0x1a>;
+		#sound-dai-cells = <0>;
 		clocks = <&topckgen CLK_TOP_I2SO1>;
 		AVDD-supply = <&reg_1v8>;
 		CPVDD-supply = <&reg_1v8>;
@@ -851,6 +855,51 @@ &scp_c0 {
 	status = "okay";
 };
 
+&sound {
+	compatible = "mediatek,mt8188-wm8962";
+	model = "tungsten-wm8962";
+	pinctrl-names = "default";
+	pinctrl-0 = <&audio_pins>;
+	audio-routing =
+		"Headphone Jack", "HPOUTL",
+		"Headphone Jack", "HPOUTR",
+		"Ext Spk", "SPKOUTL",
+		"Ext Spk", "SPKOUTR",
+		"Headset Mic", "MICBIAS",
+		"IN1R", "Headset Mic",
+		"IN2R", "Headset Mic",
+		"IN3L", "Headset Mic",
+		"IN3R", "Headset Mic";
+	mediatek,adsp = <&adsp>;
+	status = "okay";
+
+	dai-link-0 {
+		link-name = "ETDM1_OUT_BE";
+		mediatek,clk-provider = "cpu";
+
+		codec {
+			sound-dai = <&wm8962>;
+		};
+	};
+
+	dai-link-1 {
+		link-name = "ETDM2_IN_BE";
+		mediatek,clk-provider = "cpu";
+
+		codec {
+			sound-dai = <&wm8962>;
+		};
+	};
+
+	dai-link-2 {
+		link-name = "ETDM3_OUT_BE";
+
+		codec {
+			sound-dai = <&hdmi 0>;
+		};
+	};
+};
+
 &spi0 {
 	pinctrl-0 = <&spi0_pins>;
 	pinctrl-names = "default";

-- 
2.43.0

