Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798128756;
	b=FhlyMOVPlgGx7gi+aeI4UOGx1Skzu3x7315bw43edEo5qU83iDv5j3Y3pfEPQUQX8JfV
	 kCYIBreGynHqgS4h63klW1fDMChXJvZuxLMlqM9LySNCd6eNvfvMrUOzqe9yrIPJOqoxE
	 evDK0/3IY/kb13E77SR21s11vPsIwtFFmbBZHHFnxaae+qaJfHHPG6T1hdgV9QGCs4KdS
	 OegwlS+JKqseZJJ82NpOg45H+Qar/0NaOQg80N8qd9M2T01dmAm6W6B1o4b0X3wadMAt+
	 wezkl+838nxmykNuN24gbJXjC8EZGoLrcyUp1/obek/WmM2uf4KnuqUqPD7Iw6Y1CCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798128756;
	h=Received:DKIM-Signature:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=H+jJpEFkXdB9CkC9dnJit+hCQPEGoXQMWoPEJPwjS2M=;
	b=hdy8TORmJQV5nxKOXvyDcMz0mEbsUkx+rbsGbmyY8GDLUNo87maroofn3iYwFhGSpH9e
	 OAp/UF8EdHT8EdJinulS/vMghhyX1L7VEseSkqC5c7Q09bknyeu+mzb5B/WFY6D0XcTDd
	 ClPq63CRixSjuksSv+R9TVlnL6HUm5sBmkF5LDZm6+VmiPCdbV34n5mIgU66xShQRUWYw
	 iO5ZxvhtfjzWUc983O8E7pDoAy11+veW4nAX/vYKAKgIUbitQoWW2CAIrBy2lcP8Oj+Os
	 gsWnN8UhUGFNDR7xSlhoySMOVoVnp0bNw6b79QkKATENghrGIm7ExRl1NcqyYWS1gXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XJnX05+J;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3706606A31A;
	Thu, 24 Dec 2026 16:12:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XJnX05+J
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 799DB1F000DA;
	Thu, 24 Dec 2026 16:12:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798128755;
	bh=H+jJpEFkXdB9CkC9dnJit+hCQPEGoXQMWoPEJPwjS2M=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=XJnX05+JYCZKTTcMKDmP8h2micoe25RlAxACWMxJ+nFUScsyUAl1F8jt+eM86ksla
	 vU0sIiTlt/14EvPG1cl1k1u9TmI93r8heBZ7dUAok+mhISHjxdc19xUzFiM+Fw8xTt
	 nkH6FzwdzCDmN+LlFEKxGLAGA8U6Lx/S9lfPh+fCUD9tmKjTxm4gUVrwS5D4Kg+GkF
	 XvUyPpa33l/6iIc8ZcBLsk21wdvFUuLT4Shq/AoTXOJQ5kandvsNBymOAR07T9Srqo
	 A9IXpMYL0FUDc7FuyNjHZYXIWsYqZS+qfII9qENhzNHv9rG29Ijr8jonZ7y+SlkGcz
	 Uw3/ga434G9wA==
Received: from traversing.sirena.org.uk (localhost [IPv6:::1])
	by traversing.sirena.org.uk (Postfix) with ESMTP id 385263E67871;
	Thu, 24 Dec 2026 16:12:32 +0000 (GMT)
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
Subject: Re: [PATCH v2] ASoC: codecs: wcd938x: handle impedance failures
From: Mark Brown <broonie@kernel.org>
To: Yong Zhang <zy349931@163.com>
Cc: broonie@kernel.org, srini@kernel.org, lgirdwood@gmail.com, 
 perex@perex.cz, tiwai@suse.com, linux-sound@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261213171755.27030-1-zy349931@163.com>
References: <20261213171755.27030-1-zy349931@163.com>
Date: Thu, 24 Dec 2026 16:12:30 +0000
Message-Id: <179812875071.962067.17897191410188131118.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1070; i=broonie@kernel.org;
 h=from:subject:message-id; bh=1N8J9bDuQ3zY/Z6+YswnFZd0n51GpyAkTS8I8/dyDf4=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLJ1XfItZvz7e6j7glrm201BCZqfz54vOnLm96OAVPc3v
 ivMIgLfdJSyMIhxMciKKbLEZXG/rC95vYbv4MI2mDmsTCBDGLg4BWAi3RKMDNtTNdbbbz5gX7Zr
 rkyDogTPZ21W10mCGf9nrziYznjpqhDD/zD93tpdEQzs1boG3jfmfk6aZRvtvEx+z7XFPGf3s+w
 I5wYA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

> When the impedance ramp does not complete, c1 or x1 is zero and the
> measurement helper leaves zdet at 0.  calc_impedance() then treats that
> as a valid, very low impedance and can report a mono headphone even
> though nothing is plugged.

> @@ -2243,7 +2254,13 @@ static void wcd938x_wcd_mbhc_calc_impedance(struct snd_soc_component *component,
>  	/* First get impedance on Left */
>  	d1 = d1_a[1];
>  	zdet_param_ptr = &zdet_param[1];
> -	wcd938x_mbhc_zdet_ramp(component, zdet_param_ptr, &z1L, NULL, d1);
> +	if (!wcd938x_mbhc_zdet_ramp(component, zdet_param_ptr, &z1L, NULL, d1)) {
> +		dev_warn(component->dev,
> +			 "impedance measurement failed, leaving plug type unchanged\n");
> +		*zl = WCD938X_ZDET_FLOATING_IMPEDANCE;
> +		*zr = WCD938X_ZDET_FLOATING_IMPEDANCE;
> +		goto zdet_complete;
> +	}

There's a sashiko report here which looks plausible:

   https://sashiko.dev/#/message/20261213171755.27030-1-zy349931@163.com

Some others as well, I didn't check everything thoroughly though.

-- 
Mark Brown <broonie@kernel.org>
