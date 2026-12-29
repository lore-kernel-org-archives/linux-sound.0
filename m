Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798548238;
	b=r94Fh6pLRHbOhNf6sCznfDCNCAkh8cUcmMf33nGKKfhIP+gA9C3vMrf/l2LTu2+T1E0K
	 dJkwZKeuI4RIG571mCK0q2nppq8cWB+eUcmIzv0XRi2iS9hhC7as05U8Qi87kF8X9XuWI
	 WCo71VwJ1itK5FDPCJgmIkyayWx9sQWD4ICfLPOAbrBjrK6cSgNFC73MLFMhU2DRsC1f5
	 Dl5yrJ9fcZRkukPPUnNvjpPUjCaH5z8DvUlTYvQfA8UZVLkCU7sgB7qM2Nx+0aHjzNBlH
	 gtg3Zv8EgG1JQLUnbszSF6s5kXfvCNBWlzbVOR0zyUyTRyunhmkl6s68NF6srIWA+0w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798548238;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=TGSY+/yqzBqldHlmh0HhSNuZgIq7Zlo1FTyzXoVxQfg=;
	b=UKSIAuOYkjawb+iFWpDc7xSz2hg2erunyZxq45DdXV5R3eaxb3UoJDFBajbI9OTb3PJ8
	 haRIvInmoFOk5+x6Y6Dm4BH8GZqq8xc1DrA2vxrkLVwKfSMdNHJwbyM7Fl8SaepQRK1Cy
	 QLvpnKBlrmWFFoIHz8RFR1Co8dwlbhCdEbRm0CIbIs6Uz2P6zZzFa5/QE33VhnsT8Jai6
	 ScGFE8Of2J/bjZy17ywZTYRr3u08+hCqJhBI/HYM5hW6U6KAySu9JC+ImlLJDedHS25RX
	 /QZWc8vz1WY5M8ydQ+LdFuX6aYLz9Ra+CxctPxqaQbnlQViA4jFBJKPKvAQrHTOnueg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=KoM4NtAX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CDCA606A335
	for <linux-sound@vger.kernel.org>; Tue, 29 Dec 2026 12:43:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CDCA606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=KoM4NtAX
Received: from ptx.office.stw.pengutronix.de (ptx.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::109])
	(Authenticated sender: relay-from-ptx.office.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 43D38200D7B;
	Tue, 29 Dec 2026 13:43:55 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1798548235;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=TGSY+/yqzBqldHlmh0HhSNuZgIq7Zlo1FTyzXoVxQfg=;
	b=KoM4NtAX0wYTjr2cPWcF01B55IBE/yLOpb+pu6jxflhDOr0IXXAuCldPhIKQacv24kVSZ/
	4IQ9xbKWINDvhMIfKEPNcI1NMtrhFSUGh9tJBzkwpFS6oPvWdPyzh+XfgYH3HCKYW/+TzM
	dn5fzAl/EcaLkfLpaaYIu9KE0/xcN9/1IrpcqpyVaZvDXXJB4qSHYQWwnTpLxuF9sUIpdu
	o9i5nsOFY4IEQ3W2z3oLwPekbE2x1TK9ud6ECCJRfJb4dKbqJ/zdEX1GLqHQtCyyAPlwGb
	6iRMYh+lmdLjTo8bpNxW0whBdzMx9cLiVG/B34LY3Doi4Q6xvWYBOKfEKJoCag==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1798548235; a=rsa-sha256;
	cv=none;
	b=PldsVgb5vK8YCzktZMcIO1Z7HK23GnOTK3M1rShSj3tLnhecth9f50sD4UUXCjNZraJUVJ
	p+BYUrWw0hzHjFcx3ad+x+QaiMcplQAsal6SS8fpw7QFRI3tqNLKNT3UyN6DTWct+crsL+
	kwoyr/8vnPOYe35XlqwuyRUhIZFK5vhBL8HRdqHnGCqtgf5BctgnV8ujN9hqyB2Va6eTFr
	leStC5KGues8zaBbFmAhPSzx/64bTzTT3f2HhW8yT6sqqILLp/KEPxdEGvMJDdRckyu4zF
	2oU0+C5VG50o5yhabe2R+3ek0WUdFHUU4g0oY10swt/RiOz1u5p2eBsevHIzWA==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-ptx.office.stw.pengutronix.de smtp.mailfrom=ore@pengutronix.de
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1798548235;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=TGSY+/yqzBqldHlmh0HhSNuZgIq7Zlo1FTyzXoVxQfg=;
	b=CgVvR7ITFlOUG0kA0LVZtEnsaLwQUp3awMGxjvux9jp4DIQiV4HjbXJcgFLEBmWkwTSR5E
	UFyczSNm32+jixI8JEgiJWiGZOMJtaimtTSt4YDzDwNtV56Ye5p0O9x96HwrlVJc7XegqC
	vBX2racYJn51AmozfQxy0KJrSJ3iT7DVLr4M0Se0lC2cnjD3xqa6++ytHNEOVX5cGFXiTu
	kr7SfUCRrA3otC6HYiMX2fKtqJAkbHhC4Wp9PqjvP9bQqIv6P7MA6BFkLMM439brxl2rH5
	WDqoHWt/U152CDkLB0lpT8OCGQkQ/BT9qdgthI/1otS8A2anX+m74pgSrnzzPQ==
Received: by ptx.office.stw.pengutronix.de (Postfix, from userid 1058)
	id 2AD691BFB70; Tue, 29 Dec 2026 13:43:55 +0100 (CET)
Date: Tue, 29 Dec 2026 13:43:55 +0100
From: Oleksij Rempel <o.rempel@pengutronix.de>
To: sashiko-reviews@lists.linux.dev
Cc: linux-sound@vger.kernel.org
Subject: Re: [PATCH 2/3] ALSA: usb-audio: Move the Sennheiser PC 8 onto the
 shared PC 8 map
Message-ID: <azOrC73iOcUBAsiM@pengutronix.de>
References: <20261229-pc8-db-range-and-names-v1-0-b26e6309ad32@pengutronix.de>
 <20261229-pc8-db-range-and-names-v1-2-b26e6309ad32@pengutronix.de>
 <sashiko-outbox-291522@kernel.org>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-291522@kernel.org>

On Tue, Dec 29, 2026 at 12:37:40PM +0000, sashiko-bot@kernel.org wrote:
> [Severity: Low]
> This fixes the wrong dB range mapping for the Sennheiser PC 8.  Should this
> include:
>
>   Fixes: ab2165e2e6ed ("ALSA: usb-audio: Add dB range mapping for Sennheiser Communications Headset PC 8")

Deliberately not. The series targets for-next; the cover letter says why
none of it is for stable.

The Sennheiser id has published the old range since 2021. If I read it
right, a backport would move every saved level at or below 28% of the
control's travel onto the muted setting, once, on systems where the
volume works today. For a stable tree that is a worse trade than an
inaccurate dB scale, and a Fixes: tag invites a backport to be proposed.

The provenance of ab2165e2e6ed is in the commit message as prose
instead.

Regards,
Oleksij
