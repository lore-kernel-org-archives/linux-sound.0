Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797152831;
	b=RcLNlYoi1e80jti7kd2JuchhDa2T6RUVoGWpJ/btu5KgHRDVpESAP95FUTB9Dm1PC6Kq
	 UbNXux5IZmV9e1Sqkz9lThOgMxCVTleMyk+Q1jOf/tn+FjjDp8WSrCtOlmG4kruPab0fV
	 GQeG0yVTlBpxHwXM5w9HB+0RWO1jZug7yLeHWUQ7xs19XTPPkYy8N72+tyg5GXetqtdFw
	 ZD8Va/Nw7hU1XZxoCXzxDFIF/955kEL6glS4mT7zKfO4hZzPyZKpnLtuEom+0h69/Yy5W
	 2cCaL/mLuqsBTy4U2g42BxZRYdLmvyTyzIeYJdkopzSTyu4MQUTARlaN4LuUATohPNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797152831;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Cc:To:In-Reply-To:References:Subject:Message-ID:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=owoyLhidW17KwHblYV/2D4WDrszCZ6uqxWrouTw+DOs=;
	b=Wki4jN73p3COz5nVpDOF28+p+Gfimmck+wHkZpbZdDSVj2W0HqUc1OSN1X7hkTS956Hf
	 luasT//IJkfCW8SzgRJunkk/YqjUtZRd22mIhmgb3NXtIzl9rcGVYLesP1uSwP2FevWU6
	 GkxpuwzU7ZWRGg8VhVQcnIC4HY06Ep82tPzjFhZkpI3SAs3wSMSPf8mmKEL5H5J1jcWri
	 GLzxkhWq0pQeUtEa0gBiog9mhLohGg2LDO4T24+Lw16Z49uL6Qq+Nt0Vqu4D0Igy3X+K6
	 wIk1k10LoNPQHQ0FZXKHsYIya4OgH8CcZ2MD92cxAQtfioZKhrcwtUqOiVyk3QMgARA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U5M+9Afr;
	arc=none smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D03C4606A31D
	for <linux-sound@vger.kernel.org>; Sun, 13 Dec 2026 09:07:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D03C4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U5M+9Afr
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c5272b99fabso333894166b.2
        for <linux-sound@vger.kernel.org>; Sun, 13 Dec 2026 01:07:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797152829; x=1797757629; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:to:cc:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=owoyLhidW17KwHblYV/2D4WDrszCZ6uqxWrouTw+DOs=;
        b=U5M+9Afro5vBiSEZiAk6bTQVXEhDgad/fYtOlwDeumhn2r0/7IB8s+IGqeQeoRuufI
         H0zOqXTct4YQiWv+i2O40HZGrNhZe623hZLxtgw97ebYbSq7otjDhuiSvkGIyn83EIqW
         bIhTDXTMQNiOwi8Cd9+t8KdjEazN0hT7LLBmj4bzu26TxvNm0RZtc/d8XEZlAN5uvl46
         IWskCpO16RlFK0itbyqaQ3bVOd9L+YClFGfwcItWeiQDuPXTz+UuQi45y6dudf6XUEtn
         QXPM2QgP83pibvbPhs1NJW70NpLhYkNptRphA/7RyKmct3ZFIYN6cfADuYsd1b5A2UWs
         OQ5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797152829; x=1797757629;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:to:cc:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=owoyLhidW17KwHblYV/2D4WDrszCZ6uqxWrouTw+DOs=;
        b=dZHR4eboswXoMY+WuPjQYtT9do+i/f3yQqJ+teo505nC95pmFeJFH6NU71KfGiLb5C
         oB2DoyUjC2GnGWrrHfMqM+B8qTdfsHF67pOVvXdcSAUgzUnTc6lbs91Rfa8t8+AQ+4GG
         HWF9pf6v/Kgh8SttSHBvr3gBdEh/7xthTwfNKMTc89tg+b4P319ZDlDo2RrdzSpKQL1K
         4o5jg2xcKc67voQg+q/RjkxZYWJW7QFc19zrxqaGmy+EJFIJT4hmt1zqWtHLTFXs0oA2
         4o4rCEv3OBjuPjZFA8RqLv8Y5aIp7gowaelds/SyhwyUipNTRPqmDce49wmsK355WUed
         Zdfg==
X-Forwarded-Encrypted: i=1; AL+hErFCEeGN+eM12pOm1Slv0Ewn5kNb9p69B6ArGJc3K1nCTP80czP/+8yPbnQKCF3mcCYFXUEBggU6GYjpxw==@vger.kernel.org
X-Gm-Message-State: AB4q+uEZPN/s9fwT4OeVYcW+zNb14b2QFC9Kjwe3yWtY2OXS99Sd8wx6
	0QVFk6KTbuhwyL4DAOYwcjXgq6g6gUAqLFLHuaWlMN5/AEfPOm6ShNjT
X-Gm-Gg: AZFdTZeOaRf5oCXQxgYNUkjR9zAlNVr3LZHCGlh4i0NKN7EZ5nhRWGk/9/1yi4E1zl6
	05Yae8m5KSyYNejgDuMJ11Wu5iNVV1rFss/P41CBUkXT46lyNeSvyzo1bPyOwmI44BFeYi5oJ7U
	Nm0FYojYJAZ1Rv1LqGmzaEjiAH+mmiNf4LzIWhN8xd6NsKB8okQ5hp/j/fA9D+JsfhBx2lmMGv0
	HiRHnRaUuxN52Okeig3Y4Q7vXwlhVvaDmtKwWgblMpy66j/sDIbhbxYd+2ve7+AJxVq0GP8Ro5z
	4UWvCpGGDSN31a7ppHbmu4iz4rLdEuPMk/VKhIrLVIdpu3eZuoWlaN+Dc/4c0YdvLIBYcUKpW7a
	ta9xtBsr4qefTlYTri6FmPdkmawvUiyJn4MwkmpsSQJjadrG4bh/GKrGVieBnzOrKPaYZ22pQ7+
	o2UBZmmyLXgOr08y1guU1pmbkSt0b4vgJHuJ610rc3Ctw++TxoD7mfdOXD5gsT88o2o5y3xvfpu
	+72pUDmv8VKTde5YrjuiASDQQ6ocRUNevsmMpel+26Pl9QFWeQBjGl0RoAnbTe9By9mmwkm9hQZ
	16W2DXWzLYZ9tq3XLCI2bzebFL0/ecTUxgRD6ZwxO8sMhWzqQVNRK1N08A9CvbSlfZTUwcIFf7t
	KVYKuqNKFiojPzrF8Fr2I2TgvnBM3rhDMfcGgFn/6wkMH+iJhrcgHInrY4M6dsxn/6dyx3+MCEB
	0=
X-Received: by 2002:a17:907:3e0b:b0:c55:53d9:bd53 with SMTP id a640c23a62f3a-c55edddb5ecmr194580266b.31.1797152829017;
        Sun, 13 Dec 2026 01:07:09 -0800 (PST)
Received: from [127.0.0.1] ([2a02:8109:8892:b700:dc97:c245:690c:8af6])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5601788f56sm49218066b.22.2026.12.13.01.07.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 01:07:08 -0800 (PST)
From: =?utf-8?Q?=C3=89tienne_Robert?= <etiennerobert33@gmail.com>
Cc: <perex@perex.cz>, <tiwai@suse.com>, <linux-sound@vger.kernel.org>,
 <mrwillporter@gmail.com>, <arc@gmx.li>, <cryolitia.pukngae@linux.dev>
To: "Takashi Iwai" <tiwai@suse.de>
In-Reply-To: <87o6aqwv64.wl-tiwai@suse.de>
References: <20261211-id14-input-gain-v2-1-ff9cd7043a39@gmail.com>
 <87se02x4m9.wl-tiwai@suse.de>
 <18f075eba4372f8a.cb893ad4395804cf.8525fa31046f8905@tower>
 <87o6aqwv64.wl-tiwai@suse.de>
Subject: =?us-ascii?Q?Re:_[PATCH_v2]_ALSA:_usb-audio:_Add_fixed_input_gain?=
 =?us-ascii?Q?_range_for_Audient_iD14_MkII?=
Message-ID: <18f0c4f9a8753465.ffb52ae859519653.3c018f49249eb087@tower>
Date: Sun, 13 Dec 2026 09:07:07 +0000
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

On Sat, 12 Dec 2026 13:16:51 +0100, Takashi Iwai wrote:
> OK, even if so, the place to hook should be volume_control_quirk(), I
> guess.  And there is an ongoing work to generalize this kind of mixer
> volume quirk, too:
>   https://lore.kernel.org/20261211-sound-rfc-v3-0-1b82f044f69d@linux.dev

volume_control_quirks() isn't reached for this control: GET RANGE stalls,
get_ctl_range() returns -EAGAIN, and get_min_max_with_quirks() returns
before the quirks run. Since cval->initialized stays 0, the next info
call retries the query and resets the range again.

I'm happy to rework it on top of that series once it lands. Should the
range then come from its table, with the RANGE query skipped for
matching controls?

Thanks,
Etienne
