Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798514811;
	b=R2Bjl3wHRq6vwrsGcRxBJLg+OORKkTIAe6R8e3Yg4F7SOCt7OchCQg6kYpBIBaU7HYqI
	 ucfO81Ie7wwISm/yyxMkIqOurQLLrrLGefmUNkOisya+CrFP49LgDrEZwMH7LrOXDO5qB
	 l4YLpg9E7XHSpb6A36+9yB+GZbCAqkuXgR16aDsIszUKDJHDHEm4Ls5AZN/sK0nVb+1JY
	 6/n/YpZVLTqIDNVMPNzNNptZiCvRkUN19GamfYPfcWokqa/sKwBvUJqbiE25ah9wT1Q3F
	 PwHA807VW3upf7FBGSf9L0x80OkrDzj/Fp+O0jGOTN5Z/4hYCpYJ9gCkEmMyYlwOEuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798514811;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 From:To:Cc:Subject:X-Mailer:References:In-Reply-To;
	bh=CrkjVn6ZV3bLUmCSukaFX8Ax+8lJHtuMjuAFfam6tzs=;
	b=l3hFfVC/hUslVK59JNwI1UCKVix5dIy6nDpW3n3T3rIW4mttNYnv7gO9EFw32ywoIyro
	 uD4wQH9rugrjcSular5/WwVurEhlTS4RyMFlxXH2b2KLpth/K+uKIZTAlNDNcYDBXQQ+j
	 SwqhG7lgeSwc/0sfjnkzOtev7RXBH9Mufl9a6xwCT8/fB1tdEAKOxE2LUFykLgQWnHEw5
	 blYq9c0RfLWqW5TXfl/jgQn/AvbbtIcZWviax4TQqIZ+o0oYwyXiFhutCzOEE66npRXb8
	 7zfg4tGljM9FMkmwg+LRBr7hJtMkjDvcybIl4vr1jBTTzccYUGR+KskbXumUuVkolJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PSaKa0bK;
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 311D5606A335
	for <linux-sound@vger.kernel.org>; Tue, 29 Dec 2026 03:26:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 311D5606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PSaKa0bK
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8e0bcaeed37so6173935b3a.0
        for <linux-sound@vger.kernel.org>; Mon, 28 Dec 2026 19:26:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798514810; x=1799119610; darn=vger.kernel.org;
        h=in-reply-to:references:subject:cc:to:from:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=CrkjVn6ZV3bLUmCSukaFX8Ax+8lJHtuMjuAFfam6tzs=;
        b=PSaKa0bKgrtWFNqkQ4qwxI6oJs6KvvX0Z2KrGAp/62rhKS9TiKYgYNdwMonpOGaijb
         GVLvtEo2XzaID6FNRNhf83tTF9EdNpZm8x8NNHjNjBJnL29s50KKaEkuBUaEUBYjbGQM
         PFqlN97A+DQC9puRV7ncZX2Oaj2OyIkGyQnq3zMHEsq4sPzY2+b32Nu1xfp6K1REbfUU
         fJQr3iVo6Fu6GkKMY7xpQ9yqk6BqJ4aVQlCOfejK9g8uKeYb19klOkRVLbrGP9/NaM7d
         JbzW1nXPW1Y7lDCEEM/5838bu6bp7QrRlSPzbbOL1WWQokbT8QNG5KUykLo3XOXQzUBl
         vNow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798514810; x=1799119610;
        h=in-reply-to:references:subject:cc:to:from:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CrkjVn6ZV3bLUmCSukaFX8Ax+8lJHtuMjuAFfam6tzs=;
        b=h6TvCmiQdfZsD5COcU4MEHozCqPfscMTchkPnBR6AFxGAMkQLQeM1s0nahZBnKYX03
         91ERpaBAfQHU06OkbERB/fdnIJxt6GnQVXs1p3t8go+HrxlCDbeEPPcTxX92ZiawT1PL
         HnpLiFYxSLQL3wU5tcUt9by/pV7wyuGFPCIaOVTTUiv6VWJSCyR1NBRtDMXaGKQojV24
         boe7401tqSopcpX9SsPZHcgxYX0rFL0SHaugaRbFLqPBVpDpIJ8qdokEUKbuXrvTGonl
         OlhxDKxvmU8vS7CNCHzIlSLnJrUED7mcoiXoPoCQKv67Dkxz8J3MPgoBI0VZjM0S7AjC
         yl8Q==
X-Forwarded-Encrypted: i=1; AL+hErFq05eK34D5KWfgo7ZcqWoqaD6Bm5leBkd93v+vlTmCO4RR3H8USk4aod3ZvO1VAisYgop3i1JcipIWDA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFM5XPId0bx0AYJZoi4h7MRh5pFxCfJw2DqnQUR9/8Jnnkv8BCW
	iY+ueO8hP4KObLG3ZkjJa9AqyqWEkGcICumdqROfcwaMv5BlfYWxc53S
X-Gm-Gg: AZFdTZeDq3PcMnP+lKsX3dcMZWz85ltGwcjxeeC3rSi7jQR7dAVPJtaWSYw1CkGTeEz
	QxsHv4I0kC8RlaiKnGsDTZJ4j1MyfTZlfJgQVigD6bxQc26t7oKwCpTQjI42o8iZnDR5DxTkhLT
	RPJkb7z6624mr7UglHddl9DElqLjE0Ts4R8ocw/eBuheKjeamb+LUHecbPuW3X6zdOXCIwpXV9W
	XHzVOhYcspTVH954pxC9AydjJOsygGpGSfWUjnyYL9IN8DUgkNFzoi6GHaoqXAQOD0ClpAXrORv
	C7rnaLNuR7PBtW0uFCa9WHKkjgAfEuzfniY2BT+Z4oXFfN+0gdBo6pzYXbAF1QVJwZGu1PFzkAp
	4WChaPtkRv4eS+wgUP/8TNcro9wx23qTvJ4fepP6WiLbLlNOYkZSdugfLkvLzwcLrLTIQLyjSSL
	1nRXCd3rgqcWiCvoEpsuOof2gU/zr0Y+1rNRaJl7u06TCWvY0FuxcbSNunFqr7vOubXH46bzfR8
	TXfT2ESbFuXbUfifh4CBaDwSRzLSlMNoRNXl22R/oqd1RmraV1zUHSlmWFyiBvMEd2njbeKf/P8
	rLxvlZqUz6rlliTq1dlBh4nkWQRh3a3SeP42fUkaWNa7xw==
X-Received: by 2002:a05:6a00:21c2:b0:8e2:ea7:b78e with SMTP id d2e1a72fcca58-8f274c0a279mr16110594b3a.3.1798514810299;
        Mon, 28 Dec 2026 19:26:50 -0800 (PST)
Received: from localhost ([2a09:bac1:7aa0:10::1f1:1f0])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626d04dsm21915751b3a.37.2026.12.28.19.26.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 28 Dec 2026 19:26:50 -0800 (PST)
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 29 Dec 2026 10:26:45 +0700
Message-Id: <DNWWAFN67GBV.1P1M1V7HQKL7@gmail.com>
From: "Nguyen Thanh Nhat" <nguyenthanhnhat397@gmail.com>
To: "Oleg Kucheryavenko" <oleg.kucheryavenko2018@gmail.com>,
 <tiwai@suse.com>
Cc: <perex@perex.cz>, <kailang@realtek.com>, <linux-sound@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH 0/2] ALSA: hda/realtek: Fix headset mic detection on
 ALC245
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261228225928.17700-1-oleg.kucheryavenko2018@gmail.com>
In-Reply-To: <20261228225928.17700-1-oleg.kucheryavenko2018@gmail.com>

On Tue Dec 29, 2026 at 5:59 AM +07, Oleg Kucheryavenko wrote:
> Both patches were tested together on Acer Nitro ANV15-41 only, with a
> headset. Headphones without a mic at boot were not tested. The fixup is
> shared with other machines, so testing on those would be appreciated,
> especially on Predator PHN16-71.

I tested on Acer Predator PHN16-71 (1025:170f, ALC245) on 7.3.10 with a
headset, no regression seen: mic is detected at boot, headphone audio
and mic still work after runtime and system suspend/resume.

Tested-by: Nguyen Thanh Nhat <nguyenthanhnhat397@gmail.com>
