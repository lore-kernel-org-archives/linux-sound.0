Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.156
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796557983;
	b=Hk03ThH/D1O4vblNywxCKMLytoZlGlv2MRglo9Z5Btt4NFMhSNPhSvCx8n7X4/Tvyd7r
	 78HRWNSqwqoLjKGxPEXszkJKcNenLvwic5zQRPl70OlC0MN+ES5vOjm8RtLOBtZ8Z+8qN
	 SdZAPqZYxfTBgs624vra0CmrPZGO/pmGVYtm2LyCCmA1gY2L8XcCZnJ6mByzLqqsD72uL
	 F9GZWBjsZkff6ErTWZt9DIyk65nzjcQU7Ud5a6w39VvxFvwAo6qUS3yRFQBkI9uymkCkE
	 d/r5GcRY/iCETw/VEimBnzJVJdYpYG6nHthlTmnmQ4SFR1XKJK955taW/OB1vudvSDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796557983;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=5uiBmZ4tLmHcD9CqP7NBWbY2RIBompwxfMsw7zeGqao=;
	b=Ux20e8P37ysm5QLXn0YhyJvRuJYijc7q5OXlYerL4Ta+L58buotW5T/8EGYg6puIseWd
	 Q1hDri5KVq4k16q9ZYDuQjQyWZ7SClj5oDMCh54l2TnKDAcyGrbns6iN1r08L0hHd5XsE
	 di7nq7tLUhIuYQcnitH9bPoIB+vEJxxZgX9Uwxz3l8xK0cBAFbRnXr2VtLewWOIL3DR4N
	 be95EDMkt3I0gY2ArglpvA1XRT0OMpxnnpehEejYzVs8up/b5jujgSibYiWq79Z4iUgdr
	 bi8saznD1JHJfxqbuUoI7fdLOwAWALhpi09NGKr/vCTyf1pIN/sjVPxFBaVRUuYfBqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sakamocchi.jp;
	spf=pass smtp.mailfrom=sakamocchi.jp;
	dkim=pass header.d=sakamocchi.jp header.i=@sakamocchi.jp header.a=rsa-sha256 header.s=fm1 header.b=SfRFxEds;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=lOZN6yBZ;
	arc=none smtp.remote-ip=103.168.172.156
Received: from fhigh-a5-smtp.messagingengine.com (fhigh-a5-smtp.messagingengine.com [103.168.172.156])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EECF606A321
	for <linux-sound@vger.kernel.org>; Sun,  6 Dec 2026 11:53:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EECF606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=sakamocchi.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sakamocchi.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sakamocchi.jp header.i=@sakamocchi.jp header.a=rsa-sha256 header.s=fm1 header.b=SfRFxEds;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=lOZN6yBZ
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 6462E140014C
	for <linux-sound@vger.kernel.org>; Sun,  6 Dec 2026 06:53:01 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-02.internal (MEProxy); Sun, 06 Dec 2026 06:53:01 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=sakamocchi.jp;
	 h=cc:cc:content-type:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm1; t=1796557981; x=
	1796644381; bh=5uiBmZ4tLmHcD9CqP7NBWbY2RIBompwxfMsw7zeGqao=; b=S
	fRFxEdsavcySjBc6nBHa3I1ItDKj0bX+pQ64E9/S3oi7l0K8wiVmYydRDf3cZKmo
	Ys00q2UTphfv6q/wUBaKwwZRp3hGiesz/9yITP2lXhMWL/Tq8L/N9PiDSAhTVIB/
	L1C/hppzEh9ILqUoITCt5LGsGWSJ2P5Yh+r6wKd2GNVendTcl95MhTnSpQ9rstE+
	KMZzwmm0OC6T+EBq5JUMU+9SqVZEhmIfgthY4VxClmlSMr5OwQVfUMT/ecxHV0Kz
	ww0r/9HN/92z+KBwJcglT7x2jMmzcAvv0NEAiF4WlNAzra0xD6Jg49nKsckR7vaz
	iuYigC9Dj1zIBlLjXZNKw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796557981; x=1796644381; bh=5uiBmZ4tLmHcD9CqP7NBWbY2RIBompwxfMs
	w7zeGqao=; b=lOZN6yBZ1I8jtNhSV75LCRJELJ1HAvbaXB0H0ud6mGA6omJMK5a
	L2glcDUQJlDMbHgKqS/d0Bo7EDPUw5bJd0qpko+rsFaB1baRvKQMjw1Ai0O1k0kG
	IV7LjH52ae4z6n+YLz2Y7xNQEiQYzb/6B9vmginHW38oGkrvG5xfyjhY41BzPdXd
	TJ6tr6aW/zool/p3g69HTQLDlp3v0Zv5L1StOltAP6oz7m0QPxtMffLllnnEnMXR
	gH6Na71L2rrWeWUGiZqehCBQ+pFVRSKAFlX9unYAttc/cJ5UdElu1agrUQ9ft7Tn
	fogvapKEKspPr+pliCP0dQzbarPCKFfe39g==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=sakamocchi.jp a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796557981; d=sakamocchi.jp;
	mf=PG8tdGFrYXNoaUBzYWthbW9jY2hpLmpwPg==;
	rt=PGxpbnV4LXNvdW5kQHZnZXIua2VybmVsLm9yZz4=;
	s=fm1:rsa-sha256:evOAOJpTxKMJnulrKWLjAngqo6xjyCLAYpSoSpydE056ZiV
	q8OkyO/IZnJ+r1jq1goCYZa7635IbEjTVekB7GWzSpNguK+5qQunagzT50uxL/+N
	Egl/rl3Omkzc0G3IW3DhIfXdKlXC7KuUnyJKPGO7xOu8+dv0aKEd6pAUrHUSvxTv
	4L5mlJW1jt2a04UTSx3fLm5Ql71gkKue9jpvFZ6ZTarvCkWOn0MuPlybVSRjipFG
	Py7eLEp3tOPYOavov9Cuc4E1BOTNhkTgm2dyUL7zg/YKGMhdt6yAtWLyMs6QLTzz
	AbW3A3YRtVRmuHSdWRf8a7lf4nkKqjWjij661Ng==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:HbUx7jd0IDd65sruGtJrxSmkziz1vdu0gpLXQN3mIjQ=:afiEs9DLx9Nh7SetT41Uhp63i07B530Zh+TyA8L5PUA=;
X-ME-Sender: <xms:nEwVa4T6xxHzHA0wt0LGlq1r2oDY0leggh-CVOlaVufKyY3X4SMwzA>
    <xme:nEwVa8ooFcKeaQh8tuBecUQZIjpvwvatWYW2ZJ2q0n6GIV-vn3-lSYM08H59yADUW
    3cGy8Pl4KRvLK1ws20nGTA1FfpoTIxTV36b8znvQT6w6ZVj_mP2zQkE>
X-ME-Received: <xmr:nEwVa-Js8g4P_rv2f-UqFMP8-SfqM2jt5ifWmNr-lEUj-ndB5oKyFvlFO3XIJXaJl4HDdNBQE4DKZoJpNGbOnHBiPUnO9TI>
X-ME-Proxy-Cause: dmFkZTEPYA675FA554qSPoEAkyy6fMKKyqz0a7+CuWFwH2o6phMN5wCnhfyHZArxJcFtTl
    OluJm9SR4CZF8vb6l6rgKhjL/NK/laiPPgVRy8sa+21SBzCRxS+IpKxzMbLw/LAajceaRp
    02Y4PWy1DSvkoD3DdiPL21UgtobT/ZHsXmcvjDDCPL2slkj6MAUPRFnSrnN6+WJOfPKF5Y
    aFuZbvGbWW5aaIfaLKPsdGmijx61eHhMHN0hqafPKgNx5pH0Oa8bxL2Tuu2x4P/+ywmXVV
    bXMehsxJN8Jc9g9dGvRPTp2msoVGn5vmiNS1LgicXi+pIEtTuTT6kaOIYuXmm+V0MksNU4
    fD+v8WPj8I0ObA0viEJS6eIZyT000SNhN4z5Inqfq0q/Hvu16fr8AefCmhpjajlZZZYU1Y
    Kpx2UZ7Zpz/i4XaPNY5xa/o+ZqCAfYwwONyzO1b3hC5pmAbcmxQjQ3ej4ioeWZerlJPefa
    3OvjSJtTTaQrHqoJPrFA2BrvVPgQ8jTXFSI6girLbVOOYY2g/BbNw09fkRnJvb9CyLY1P2
    pwJ3NyiSS0w3MnQpcP5xdngirXEvX55UE77D7SmikZadkhhL2MgZN6opIY+hamYZaL2sLA
    lmwB6dtqxdP2TjqMvi/0JBi6NQJxA/8AZLdmk1r1YVvxYNm/JE1TBWKwXjYg
X-ME-Proxy: <xmx:nEwVa3qSBA3WUpyZs-w0lGT4Rwu-dsWTicZKRztvSF5wn-bpGN3azA>
    <xmx:nEwVa-y2GbCqF6Xk0kNkQ5e4NKFL0KJTiVhTYO_w5yDH9kw-SoNeFQ>
    <xmx:nEwVazNE12LloQEwWEG2aqe19XqrAh4KtKH3-CsARUoQgtWrPnPRvQ>
    <xmx:nEwVa74jK-xyK6iUjUMF6sIJ1MeTQFNZzQOjSygyvFziFyQvOjfUZw>
    <xmx:nUwVa77u89OmABSWvDKz0XVnWTvH1talYl43LFARn0tcNyymLRWsA5sl>
Feedback-ID: ie8e14432:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 6 Dec 2026 06:52:59 -0500 (EST)
Date: Sun, 6 Dec 2026 20:52:56 +0900
From: Takashi Sakamoto <o-takashi@sakamocchi.jp>
To: maoyixie.tju@gmail.com
Cc: Clemens Ladisch <clemens@ladisch.de>, Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>, linux-sound@vger.kernel.org
Subject: Re: [PATCH v5 3/3] ALSA: oxfw: bound the stream format entries to
 the response length
Message-ID: <20261206115256.GA166845@sakamocchi.jp>
References: <20261206-firewire-avc-bounds-v5-0-90b1f7e5ac3d@gmail.com>
 <20261206-firewire-avc-bounds-v5-3-90b1f7e5ac3d@gmail.com>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261206-firewire-avc-bounds-v5-3-90b1f7e5ac3d@gmail.com>

On Sun, Dec 06, 2026 at 06:30:57PM +0800, Maoyi Xie via B4 Relay wrote:
> From: Maoyi Xie <maoyixie.tju@gmail.com>
> 
> snd_oxfw_stream_parse_format() takes the number of two-byte entries of
> a stream format from format[4] and never sees the length of the
> response. A count of 254 or 255 can read past the 512-byte response
> buffer. An accepted format is copied into a buffer of the response
> length and parsed again later. A count that needs more than that length
> reads past the copy.
> 
> Add check_and_parse_format(). For an AM824 compound format it returns
> -EIO when the entries do not fit into the response. Otherwise it calls
> snd_oxfw_stream_parse_format(). Use it for each response from the unit,
> at discovery and in snd_oxfw_stream_get_current_formation(). The cached
> formats passed this check.
> 
> Found with a CodeQL-based static analysis tool. Reproduced in a
> userspace harness under AddressSanitizer. Not tested on hardware.
> 
> Fixes: 5cd1d3f47a63 ("ALSA: oxfw: Change the way to make PCM rules/constraints")
> Fixes: 3c96101f1900 ("ALSA: oxfw: Add proc interface for debugging purpose")
> Suggested-by: Takashi Sakamoto <o-takashi@sakamocchi.jp>
> Cc: stable@vger.kernel.org
> Signed-off-by: Maoyi Xie <maoyixie.tju@gmail.com>
> ---
> I used an LLM to help write the harness and this patch.
> 
> v5: Keep one parser and check the length in a wrapper, as Sashiko
> suggested.
> ---
>  sound/firewire/oxfw/oxfw-stream.c | 18 +++++++++++++++---
>  1 file changed, 15 insertions(+), 3 deletions(-)
> 
> diff --git a/sound/firewire/oxfw/oxfw-stream.c b/sound/firewire/oxfw/oxfw-stream.c
> index 5e36d7153a7b..ab17e4f81610 100644
> --- a/sound/firewire/oxfw/oxfw-stream.c
> +++ b/sound/firewire/oxfw/oxfw-stream.c
> @@ -484,6 +484,18 @@ void snd_oxfw_stream_update_duplex(struct snd_oxfw *oxfw)
>  	}
>  }
>  
> +/* Check the format in a response from the unit before it is parsed. */
> +static int check_and_parse_format(const u8 *format, unsigned int len,
> +				  struct snd_oxfw_stream_formation *formation)
> +{
> +	/* The entries of AM824 compound should be within the response. */
> +	if (format[0] == 0x90 && format[1] == 0x40 &&

Can you decide where this actually belongs? Either here or in
snd_oxfw_stream_parse_format().

> +	    (len < 5 || len < 5 + format[4] * 2))
> +		return -EIO;
> +
> +	return snd_oxfw_stream_parse_format(format, formation);
> +}
> +
>  int snd_oxfw_stream_get_current_formation(struct snd_oxfw *oxfw,
>  				enum avc_general_plug_dir dir,
>  				struct snd_oxfw_stream_formation *formation)
> @@ -504,7 +516,7 @@ int snd_oxfw_stream_get_current_formation(struct snd_oxfw *oxfw,
>  			if (len < 3)
>  				err = -EIO;
>  			else
> -				err = snd_oxfw_stream_parse_format(format, formation);
> +				err = check_and_parse_format(format, len, formation);
>  		}
>  
>  		kfree(format);
> @@ -664,7 +676,7 @@ assume_stream_formats(struct snd_oxfw *oxfw, enum avc_general_plug_dir dir,
>  
>  	/* parse and set stream format */
>  	eid = 0;
> -	err = snd_oxfw_stream_parse_format(buf, &formation);
> +	err = check_and_parse_format(buf, *len, &formation);
>  	if (err < 0)
>  		goto end;
>  
> @@ -746,7 +758,7 @@ static int fill_stream_formats(struct snd_oxfw *oxfw,
>  		}
>  
>  		/* parse and set stream format */
> -		err = snd_oxfw_stream_parse_format(buf, &dummy);
> +		err = check_and_parse_format(buf, len, &dummy);
>  		if (err < 0)
>  			break;
>  
> 
> -- 
> 2.34.1
> 
> 

Takashi Sakamoto
