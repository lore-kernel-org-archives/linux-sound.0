Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796909002;
	b=xMmUklwU1ixFNR0AF8K69fQKvgGnwr/x6Eo0Tfb05Vd9jFIdaC2ZJSi6XIYeymV5bRK1
	 XBuJgBT8dHqX+NQt3AGF0JtGSEPDwyJ14mRwlf+nNEbpZaWUFBPGR8J8ntpdmf0/kAAZD
	 jpGsp3fjpUlYLEeFCvg66ZLIlP3Px3Q/HbJ5PBuYIxVshIMhVNhOUcyDAwUCPlWAhivua
	 dme/Ptmb5BFCuot4p6W0c7zQvx8vO4Pheap9C3cajKvl3sejPHdBZ9F1HYeFA74GWOHso
	 aFJYlexp/Xyemmav+nf70iiQing1JHDQ5/WB6n0eQHwtogL7CgjGBIm4qWk8r0GQXbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796909002;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hG/yg7GQUXmpsuRRuEK7rLw9RvwF3mvR2zfsgrLGiMI=;
	b=En2WVBOxuLCvKjzbBp1iqjYYD1k5By/ldZfmEXWYP5iwKVjKR6Wk+Et1PKD4YGy9MN25
	 jV09+rUM5gCdO3XVfvwsHaqcUEP0P8fq+UHsevjc50xS9sT0ViKSDEuQNMifjfeSMux4g
	 sskfZ17eUKIJulxQUQpXBJfq1OOmLtrIxX61157+QhAPjWZabVFdh/iic1IWAy7EBN8gc
	 E/TjlfTVKeka0+zcu5YYorcXICa3qbqFVn2Xrx0IqNBcbA9aV76U9tl/7cUbND5aN7Rq3
	 O0Zu/x4lCyLQ/SXA9am7fMO4siDQOnzlN4U3CrHbbwGFvj/24JjlsM8u/B+c47bZuMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VxzrdcJf;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C365606A331
	for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 13:23:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C365606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VxzrdcJf
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bc254f61cdso869045e9.2
        for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 05:23:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796909001; x=1797513801; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hG/yg7GQUXmpsuRRuEK7rLw9RvwF3mvR2zfsgrLGiMI=;
        b=VxzrdcJfQ3y+VwRmruILJg1JPTaEi+v92JdIX8qqhJgsZkzpnBVTypJ4qhW1IY8iaD
         1fE0sL8YvDMniHwTER3VJA7KAO4BL1AwGGdnNuZN5C9/cfJaywlVEf9kES/EUzHi/wih
         kWvauPAcbNNd/x8bFuAAo4jXSNC1uDZoKe5zSVbcTbw3wCI5DUfqm8Mij+NVeV0fITr3
         TVeYzm2oFuKlJDxf01n6hLmx2+yKN9osNqTZ9+OmQxv9z/gspSCfM6epqqyFkp4qoeNP
         UJ8Tfqn/qohUnUrunpI/y9TLrv54rVLGAERj872vR8yzoukheli0yUjH725f0Fg+FeCR
         9T0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796909001; x=1797513801;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hG/yg7GQUXmpsuRRuEK7rLw9RvwF3mvR2zfsgrLGiMI=;
        b=ixxmphV47/M44tgVWwMPopF63WQY16EYO17RXAjldRvlWjHRaIq8kkjCcLZa6CPiv0
         XFZqdv5rgBuepEvsmgAdadmS/UXnZNfkUI8qkKY2Ivkh6N9k441FXq/ApOVHQTF5Yo1N
         8lUuKQguBm7voxiL0FhfFZBxKwxQsGD6n9FJKa7AY5hWuqYivKIwxkH2xbHMjX7+NWJM
         En3R3IDLveEGuBB0jtsvrhcJCZOvKba7LiQsx/OfSo8rcpm+Qic7xm4UpQ4DaqTkkj75
         JYNn7n0vGLYDEE9OM68+N9HYFna9ZlWtfsnuPfFs1V+pVCTNh/6a8lSh/aApz+0KK5O+
         Yh/A==
X-Forwarded-Encrypted: i=1; AL+hErEYvs2ct2Cf30flth4FynePgcAOJnCdTj0xisRTqqCMqe6Pv77f7u6n9TI9r/ec2twUrGPX81Tn6T3RMQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z97u2xz2rAwgIx4BaA5C/4Sb9kgtO/DMmSGtFVidNYvpsZPOC0E
	kJL1dXdIu3t1MsPr83IjzoJb8VIMEwqbyMRbMh19ydCaMsfuZ9wsczjQ
X-Gm-Gg: AZFdTZcf27lETXNXw4AWpSH9rGg2tMG1D0GWArT5okjua0mZVQMifyOdZ/HIrCwww72
	rCVhskz5l64ZH0vpfwZGhDUhgMlGySjvw5pmZWHrsm4mZm3E5o06FQ4o1ij6pVOwlfVdoUlHeJP
	htVprG0ys1vXo/7WABh8nn7LGKM4IU2coaF8ca9FGwkypysSMfWdClpz22xCfX4N22/ScHpiL0c
	ZsNRlZedjszAApeLwD0rPAxeIISQmDdlTsFXDYRPqeRgzU8HCNzedC3D2yVnNzGRan3kdflYyDP
	JDtYdQD8sATg3zLUR5IO02kLj5uk0ExbbnOcE9xK6YIU9CIfQ272IbWu/L3GG3Yo9fA3gS8IEBj
	KDPOsyi6JHVspqCeknhnG26v17HkQJeLxOEbvJbx2Py/YWlYmS3fZ8HkyTvPBW51DWQQan4ugjX
	jMdp58F+i5tHl5dx12GvB8/w9KpeE6m8Q7iLYp41P+UUhlktNY6Fzoab1BZgA5HJk4FalnUEpc9
	t6yu8s9uOZz22XSQIrLeypQJJ3QKV0AO3JzdowXSiuEmcckz5Qe3gNHYcNGSa12G+bG6MqS41NW
	7G5HM5jpdViIpapuHmvw4o+iSZZJ4BtGOcM=
X-Received: by 2002:a05:600c:a087:b0:4bb:a5f1:fc5f with SMTP id 5b1f17b1804b1-4bc0ed3939fmr114540445e9.26.1796909000819;
        Thu, 10 Dec 2026 05:23:20 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4551bbsm58157695e9.2.2026.12.10.05.23.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 05:23:20 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Mark Brown <broonie@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: [PATCH 2/3] ASoC: nau8810: Turn the PLL off when freq_out is zero
Date: Thu, 10 Dec 2026 14:23:16 +0100
Message-ID: <20261210132317.3605139-3-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261210132317.3605139-1-mehmet.fide@gmail.com>
References: <20261210132317.3605139-1-mehmet.fide@gmail.com>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Mehmet Fide <mehmet.fide@screeningeagle.com>

A stream on MCLK sets the system clock to zero at its end, which only
returns from nau8810_set_pll(). Turn the PLL off and forget its rate,
as nau8822 does, so the next stream that needs it programs and starts
it again.

Fixes: 04618f0ed2b1 ("ASoC: nau8810: add MCLK support")
Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
---
 sound/soc/codecs/nau8810.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/sound/soc/codecs/nau8810.c b/sound/soc/codecs/nau8810.c
index 1b462042a110..87ff5011b3ea 100644
--- a/sound/soc/codecs/nau8810.c
+++ b/sound/soc/codecs/nau8810.c
@@ -568,6 +568,9 @@ static int nau8810_set_pll(struct snd_soc_dai *codec_dai, int pll_id,
 
 	if (freq_out == 0) {
 		dev_dbg(nau8810->dev, "PLL disabled\n");
+		regmap_update_bits(map, NAU8810_REG_POWER1, NAU8810_PLL_EN, 0);
+		pll_param->freq_in = 0;
+		pll_param->freq_out = 0;
 		return 0;
 	}
 
-- 
2.56.0

