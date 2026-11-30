Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796046757;
	b=gnmc+vRH8EMzIgiajBi6rYQIRgm+PnQHO6zAO2i+Wx/8zKvW8nfFXNWMZxXSUpunlVBy
	 NRWNIiiTst8xOpxLGXXoO/Vy/jU7rFPlY2L/KhePJlNv2+CYMGg9BgnP0d5yKqryxp4KS
	 wldA76ppsZlmOp8ZuftQB2z42HsAG5w2l5kxlTPiqgJFk+hoD6Ix8vzjV2+3xuITc2E82
	 FQTO34T8QBLrsizq9x/HHV4TGt3eYoIBG38Vw0LILywWFWZD3YirjKIIE5cgNwkqgnP/s
	 aSQ1QvmdlSlUc7avynFwSrZMzeJdDaCoh6o+ZCEgaJPM6F7zB5wA7dlF3qCThGG43Og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796046757;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=D3ukpBmkpvM7If9V0Qzdr21BaKjRs4+Fk1f4AxWY07g=;
	b=AvsxX0Mz3DhOaSnIb4TJcNNoR/SeW5s3yCmZxtxU/O9dPX2a/kZvYOEc0YDdldbXJP28
	 XKJl9kXhZov4QQMpz0T2YBgWXovqSG3pDWeG6wb1VAr/FEHAJf4Qs0ETonZHFa202C/yH
	 F6TBxMFAC51NCOEBLlQ6x9hMzkFnghSjH0g2URVWG9I8ueP+lK4cQAp6YvXJBwqhoOfki
	 G8IUKRStQZbiR7iTeJpElcXUT5SlFToadhcIeEi6PNn/s+6HJMJ06ekKu4Mo0XhDD1mkH
	 mpffBnfep6E2DAnh9ViHssXGcN8wyZ8Ydr5GIhQ5l34PyJuRrZmHlN0QWMfDeKAqtrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=UCKhjuu3;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8786B606A31C
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 13:52:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8786B606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=UCKhjuu3
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so100089235e9.1
        for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 05:52:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796046755; x=1796651555; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=D3ukpBmkpvM7If9V0Qzdr21BaKjRs4+Fk1f4AxWY07g=;
        b=UCKhjuu3Z+xsAVD6lQSlXjKcOSjaM45RxZ3IVT5E6nbnUSrNpb1W61vSOAiUmeMMly
         pWPg5VZZlLf+cjuJqE5jApzzl/pSK6CU3weZgrscknYFF2WwT+/G2ukppgEwEtxYMXoA
         QrgX/Hp0sB8Ii3ThkB6IsJalR81CWbddRb5udwAVYwcbMM8Cr/RLWbt1mSmQZMB1stT3
         4GNu2MAvuzJNv5DUEa9BuMbOeY2RDWSy/nYXf+KkNpGTHwqMRntut5TP+ZNIJphVC/tz
         t1zqKfYyi6PGB4PAAPmct6gk9nK+TokcqxQakcQ3AwEIUQBenNIyywUUPK+391KwqpMP
         MycQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796046755; x=1796651555;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=D3ukpBmkpvM7If9V0Qzdr21BaKjRs4+Fk1f4AxWY07g=;
        b=V3tfJ50bPePhkc6Tzg4odhI8+e54MrJurb0qbbtjIDA+0eg7xK8dJ0k5s58iNesBs9
         TZoTPQ+9DemQ8xkaTjoS5HnxSvDuCX4NJ3UL8NxN9VMZA+72FShUzHeKRDRoQbbKfej6
         fqjMP9Seg0s3juoP7+YeiQ9hdSjzNYXWzVAQBJjX7s8viYwOnDaC8T+ccREAv6OYX55P
         84KIs012vYy9zK1DFzDhPGZQYXStZ8HpHiW269m26UQYHLvDt7sax+sKXyJ1iK7KDjJK
         hcA5JDt4Jz1w0n0H8Sbt/S18ano4bzTi63fKPUTAp40U9y5yl56aE1F43jMjAboZ61vC
         kRxA==
X-Forwarded-Encrypted: i=1; AL+hErF8pX/ZYGxVOoD3by+7aE6snHzUC0xm6R6dm+EppUtxr06mphiDHKMUFXlTOrGFgbxHUz3MI5l4fiYu3Q==@vger.kernel.org
X-Gm-Message-State: APuU4Z9gQmrC1VQ1vdAmli84uf/byC2Xzsk/43CgK8s8ZkElScz2r7Bx
	8wXvDodfKiea+KUMhZH0Ce2p0PnJm+cLjchQivNSceXhU25umio6akyfISmJNcbEM/0=
X-Gm-Gg: AZFdTZc43DadIj7BYoIKDnKatU3192U7Eyv3dsYZjT2agKxynmT8WOVQ0CPdvHKQgqS
	hTidP4azzuszKo47zzbUJ2wajneCvDjfT1PAdJiiVFfwZXV93cs+X9Of90e+3IbP/JGXJLOBcQN
	UiCMSMfD04TkdgEyQJ0mVbEDYIQZxKpbOl2q101c6COSmSCrpmO5rVPVZq2QmmJpSLjD8PSaE7H
	BIfAymFyfcFCBRXJbhvvY1GUqinlPERJPmQCGMvqFIs0l9lUwkAP2cvseBjXoVdKDlm1j7dZ00a
	6YDvFYCiVf0DPVUV421Kvf16CinXnjaA1DOiMBiFUZecakxBsfk+q8kJQ0lnIVCSkcIf2BtUj62
	lQa3kB+Y0KVhgCCKd8Pt9k9wLt67pq0UhQC+NOGlYqby+G2Aw2IKp+Sbd0HfI0OLvX9zYQO2Dpj
	m9QKjDaDqtFqvFz7uzlsrvMDsthItMCLTMEbdn9TsBz04vv/Ui7bCxDNKr7Bow8UNGoI+6yPslm
	Z1YyGnWqks4/Uv5bwXRAtWVrwxL1RtrjO+e5dOSMeg+K/QkDXK+k+aeE/wRV0oPsQD0KBTk42ea
	YftW2jUPM51jcybcQDKqxQRX42N0Snn9fRrEPn6137mQasuzY+W/bJc=
X-Received: by 2002:a05:600c:638f:b0:4bb:7581:2bb9 with SMTP id 5b1f17b1804b1-4bb8892692dmr619700105e9.22.1796046754796;
        Mon, 30 Nov 2026 05:52:34 -0800 (PST)
Received: from localhost ([2a02:8071:6e30:8500:1d24:d58d:2b65:c291])
        by smtp.gmail.com with UTF8SMTPSA id ffacd0b85a97d-4ab6b205443sm68396837f8f.39.2026.11.30.05.52.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 05:52:34 -0800 (PST)
Date: Mon, 30 Nov 2026 14:52:33 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Qianghua Wang <qianghua.wang@senarytech.com>
Cc: Mark Brown <broonie@kernel.org>, linux-sound@vger.kernel.org, 
	alsa-devel@alsa-project.org, Liam Girdwood <lgirdwood@gmail.com>, 
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
	Cezary Rojewski <cezary.rojewski@intel.com>, Peter Ujfalusi <peter.ujfalusi@linux.intel.com>, 
	Bard Liao <yung-chuan.liao@linux.intel.com>, Kai Vehmanen <kai.vehmanen@linux.intel.com>, 
	Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>, bo liu <bo.liu@senarytech.com>
Subject: Re: [PATCH 1/1] ASoC: codecs: add SN622x SDCA SoundWire codec support
Message-ID: <aw1-kXWSesyxNj18@monoceros>
References: <20261130081210.40316-1-qianghua.wang@senarytech.com>
 <20261130081210.40316-2-qianghua.wang@senarytech.com>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="b3cxvyb2w3lfm3hp"
Content-Disposition: inline
In-Reply-To: <20261130081210.40316-2-qianghua.wang@senarytech.com>


--b3cxvyb2w3lfm3hp
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH 1/1] ASoC: codecs: add SN622x SDCA SoundWire codec support
MIME-Version: 1.0

On Mon, Nov 30, 2026 at 04:12:10PM +0800, Qianghua Wang wrote:
> +#include <linux/mod_devicetable.h>
> [...]
> +#include <linux/soundwire/sdw.h>

<linux/soundwire/sdw.h> already includes <linux/device-id/sdw.h>, so you
don't need <linux/mod_devicetable.h> (which compared to
<linux/device-id/sdw.h> pulls in a bunch of unneeded headers and thus
increases the build dependencies for your drivers).

> [...]
> +static const struct sdw_device_id sn622x_sdca_id[] = {
> +	/*
> +	 * SN6220: 0x184c and 0x6220. SN6224: 0x1850 and 0x6224.
> +	 * 0x6220/0x6224 follow SN624x (0x6244) part_id naming; not 0x1864 (SN624x).
> +	 */
> +	SDW_SLAVE_ENTRY_EXT(0x0496, 0x184c, 0x3, 0x1, 0),
> +	SDW_SLAVE_ENTRY_EXT(0x0496, 0x184c, 0x0, 0x1, 0),
> +	SDW_SLAVE_ENTRY_EXT(0x0496, 0x6220, 0x3, 0x1, 0),
> +	SDW_SLAVE_ENTRY_EXT(0x0496, 0x6220, 0x0, 0x1, 0),
> +	SDW_SLAVE_ENTRY_EXT(0x0496, 0x1850, 0x3, 0x1, 0),
> +	SDW_SLAVE_ENTRY_EXT(0x0496, 0x1850, 0x0, 0x1, 0),
> +	SDW_SLAVE_ENTRY_EXT(0x0496, 0x6224, 0x3, 0x1, 0),
> +	SDW_SLAVE_ENTRY_EXT(0x0496, 0x6224, 0x0, 0x1, 0),
> +	{},

No trailing , here please. And if you ask me, use { } with a space in
between.

Best regards
Uwe

--b3cxvyb2w3lfm3hp
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsNf50ACgkQj4D7WH0S
/k50DggAs42+N46g/yJp8S3lyvnTNTES0xREbxlPdNz/fuzyV89aDAIKb8BOYxXd
oGQktbDG3FTU0l2SATpBmU2bgJQRX1OXKnb4vPl7RT8n+KZGmDhpD888XmebdATi
BcMinXchsoRtTUzpaaqm+j6BzSU6HA/8LlV6Bf3pO8UcTx9He8B6K1E1jBOElx1T
0h40Saq4g06/wu2n01hYDtT/xtcMzVMH5kmj5VUsusvgKuiKhJneNvvTLryHSYEp
+6vkp2JyE3L1xUhRThDi/jS2wNwH4tVncwb1d5TKuVOIcATbLzjqfP/AspSGvhQO
fBD706R2eRReLyF6rp5xOFEqEbkoNA==
=qx+Q
-----END PGP SIGNATURE-----

--b3cxvyb2w3lfm3hp--
