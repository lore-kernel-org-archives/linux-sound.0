Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.144
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796704687;
	b=h7nGxIIu/KuF4R8e0sBLJ8DGhtmoFeD45DZ5VYIxZsAWyetKXlm5JYgFJ4avsTMIu7zG
	 NwQ8O/WAvulcTA8TvAoKmAMFm7B2T3S+LHEOdaVZxpK/rF8YSvhKHkQ8JYqz/i8a/k4HH
	 i4g8TSLl8/XLO9xadLTpIlLbVkrNuZm8kEp7VjPShoWQbfJXuwLCiEaVljx/HxPFnuC+N
	 lj7JVfnOYnmQKDqqf7lRLBC1zCVwypaWmEK9pmwVR5V6XHxh9IegCdeZSDiC5W+ZL/ISJ
	 ERQotSS1vJV6A9EMYzKbit8AzK2lCJsqIeo0ACZlKxcxE7hSvDJz+Js+dU7QP+DkVVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796704687;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=aWWsVB6JjLXfDfR6mKDDbnN1VF7Dkfed56hsvZN62t0=;
	b=MN24s5BLNsQ/Xoffg/BLL0rHVTMfsu3IA4anTD5wTnI84DQwa8JPu4H9Qz8s1f48B6/u
	 +xTgIIZnuQ+UoTxpmg19/47Y0FS8qnzks65ts6aAFMmCmslvt150Ecj10yTcu/G1s0eem
	 t4p8UrmGIXXjESeJoJy1NwmcctZtRP4DlsjnlZD9DWFwOxT7ZoDJ8MTukyp0OMCAmiVie
	 e3Igr8Jvz5K6KTF+aTqsPHkr41d1BjO0UYU4adcXiSUHouG2TVRezie8alKUlRdPzFfpI
	 ZyELHP+wFv6w/LK0RHvJdEG3fgbCa5HbOYqsIysV36SmhaY6XQEUZqUsrj69320FBjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sakamocchi.jp;
	spf=pass smtp.mailfrom=sakamocchi.jp;
	dkim=pass header.d=sakamocchi.jp header.i=@sakamocchi.jp header.a=rsa-sha256 header.s=fm1 header.b="XV1Fy/G7";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Kv3Uvs7F;
	arc=none smtp.remote-ip=202.12.124.144
Received: from fout-b1-smtp.messagingengine.com (fout-b1-smtp.messagingengine.com [202.12.124.144])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48875606A31D
	for <linux-sound@vger.kernel.org>; Tue,  8 Dec 2026 04:38:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48875606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=sakamocchi.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sakamocchi.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sakamocchi.jp header.i=@sakamocchi.jp header.a=rsa-sha256 header.s=fm1 header.b=XV1Fy/G7;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Kv3Uvs7F
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfout.stl.internal (Postfix) with ESMTP id 5CA4C1D002C7
	for <linux-sound@vger.kernel.org>; Mon,  7 Dec 2026 23:38:05 -0500 (EST)
Received: from phl-imap-06 ([10.202.2.83])
  by phl-compute-10.internal (MEProxy); Mon, 07 Dec 2026 23:38:05 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=sakamocchi.jp;
	 h=cc:cc:content-transfer-encoding:content-type:content-type
	:date:date:from:from:in-reply-to:in-reply-to:message-id
	:mime-version:references:reply-to:subject:subject:to:to; s=fm1;
	 t=1796704684; x=1796791084; bh=aWWsVB6JjLXfDfR6mKDDbnN1VF7Dkfed
	56hsvZN62t0=; b=XV1Fy/G72GEuvdsQGf6o+r68ffb3Xcato32auOeYHi3mx7S9
	U9VBLIbshqweZ6MNpfYFDwyLUaDQ+DfzCVdTAHBp7jwyQHrNiNawWcjUsbV/jHem
	Df2JyUnabc7f+orI4/kiQJBDXcbYw8YiYrEylbHoYAVHzOJl58SFgUgrCLwidg9I
	+ixvYvYRBiLwBjcHDRoF2hA/68XO/MdgvRbcPPUpy3zwHi01uFKGeiUQ5Fb+A+Uw
	fga+YUuoDtTPRYiwFT02s4r/dQrWG+8mGESrhdq7kmgkkd3YLZuYr2zZ64sHzwNE
	AwKPRlqnjumaAwrIh8pN5h7sBSOH831p10ffMQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796704684; x=
	1796791084; bh=aWWsVB6JjLXfDfR6mKDDbnN1VF7Dkfed56hsvZN62t0=; b=K
	v3Uvs7F75uma1KcnVEP8NYg2iJQosMXllvp5KFYQbemwwEFtnCCA+3oJRvEIN01w
	ns8x9LuS5zb25M+hbIQrtKkzT/OxJBoFWQDVoQWA236s7F0JPPcUTXPvmWtX9WNJ
	Yr+5nxkXWZxW6vncOgsPVJmvJqkIgg4M9bjjoRD+7/Cb18tiASMc2B1lgihMJL4s
	XMsdBye3CYIeVDwO16/7AOGyhFh2oXiKJDvYYCnUckEW8RMIhddkL+soUFvq3tWl
	4fEZyytPMDkAXVe6sq1k9dN9PJAa72Tt+XHuFVAqbltNr13dvBPkQ3GcOBEjs3VM
	nrkalIkFLtZDFTy+iST1g==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=sakamocchi.jp a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796704684; d=sakamocchi.jp;
	mf=PG8tdGFrYXNoaUBzYWthbW9jY2hpLmpwPg==;
	rt=PGxpbnV4LXNvdW5kQHZnZXIua2VybmVsLm9yZz4=;
	s=fm1:rsa-sha256:Y31AbEKVDwKuRSirmDqZg4iiSWAbbAOnbhSYo5P5Cm0vp/+
	mINMOYXW07Q+Yu098f4UKh02LH4eOIKmrVN2AIC5Y0yf2n/t2tLS8pKRsoYyimW8
	+h4YyhLhm07EJSWz2HmL5AJWRCz+gPCq5vA856KuEPI4On1LgqQyf2CTSCqIqFn8
	D3YaygQRhxTUN3GE0BmBH1BvPybjfAx4h97+mCpoV+7IYqeY+VCZ/55C+gnbV2N8
	TkNQTCJ4Zqrz7T7nZ2hJl1QpQ+5ZqE4kLQG0/db5CuauWRrfHhlJymdAvbGjZDmC
	Eo4e2D3RF/8n4XtgryNpszQ3dywcATxGKKjNYbg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:iULPfBKYDoGHEGE+/5+r3IaZEN1itm8dJgNLwTHTmdU=:DoPbPUiMajb7GZe+Nw4eDTye7+ctZ41mwScbSLjChxU=;
X-ME-Sender: <xms:rIkXax9qV95KEdxVUMquRurjNgMhOsRCI9OU9YhbZsJ8Z0aV-c_zVA>
    <xme:rIkXawjdssYGxEH1zj4CIhirGNo_HcFdcTSWRJZUrWpIolI7FWE1ZB2IciXpQ-F8k
    x3RB4p7jfBLsWQGZ9CUyTLl5Fcke1A7y4zr5S4gZ-liKz067CqE870>
X-ME-Proxy-Cause: dmFkZTF7+nvClqM7GfrEFjt5NL2muGey3wofa3eSYTDf+R+Pkj7fF5T21mR+jxfePnQLg5
    vTNVa8OGAdGNSXAsU5WPEhDixZzS9v9D6hXqOTvaY6dpnYMoeaESFs1wT0VmMqe2DmjOGF
    Kjet0c6X09JLvK1vp3dY5+iPCQyUCRFQjfGQ2469uNXpppYXjbAq9lBECw9u0rqQI8dwDC
    Mxym79Ko/RpRw+hHlfQfwsB+dJpRKNc4qavF1egTUL8l7qJ7ZFmMhJpQL4djbZa1cDYRLI
    G7XvaOzc6SdYqEQMPgXqvwioCbjCWmBz+N1cFVKKDhJXNm9HLYCA+p9DKj7t9e7H0aA8ee
    FpqSO2kc3Dwa/ZARrTRBnAAfG/Km3140HNiR23vFV19WY0FoHE9/JNXFI0VFxaGY6tPnLV
    GeyIhgYkHBBUotij6dw6ciIeTdc4Er53wcI+QKdgC8hHkZ0KGwhcGTRnVD8XNvdN7XIxnG
    1m6PhhNPDFld7ps6x6idCecYIVQT0G6O0rcVBnq+8nRHVVWpw95WYJHDzXgekNfKya1EeK
    JDSjyAGSbYPc8hMZH0qVolZrbwqRI2ZHCvgwNM747ncYIllqFFTPnl1NdxK9zb5EZkgifv
    eFxfL2tvxX6kpLQoV4UI5BBM40/aH3gL+vo/Lqce0IgmwHFQirjnl+167u1w
X-ME-Proxy: <xmx:rIkXa4jgB0iq4M_PHThECaUsKbG7DFcgKGyfUemBtyaBL48OuUN1ZQ>
    <xmx:rIkXayj0FTJKSwMv6Ut1I4JwTbnr8MN4gsUh0JDiejiKRmaQAt-MhA>
    <xmx:rIkXawKiqgaiYf_UY0RyFuJOksBf8Ir_CyPQ7elN7d1qUCQdvobGxw>
    <xmx:rIkXa5EgCT5oY4A-iOFQHwYOfRgGU07QXIvrOkS4t_4sA09SOBqkag>
    <xmx:rIkXawkMCSGsRmG3shjBUCZM4JBNIQ07cqLlhClBVI0twoMZas_3BZap>
Feedback-ID: ie8e14432:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 06BBE240009A; Mon,  7 Dec 2026 23:38:04 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: AMIYOgaaW5XB
Date: Tue, 08 Dec 2026 13:37:43 +0900
From: "Takashi Sakamoto" <o-takashi@sakamocchi.jp>
To: maoyixie.tju@gmail.com, "Clemens Ladisch" <clemens@ladisch.de>
Cc: "Takashi Iwai" <tiwai@suse.com>, linux-sound@vger.kernel.org,
 "Jaroslav Kysela" <perex@perex.cz>
Message-Id: <398181f9-33d0-4012-8ff8-42334706b678@app.fastmail.com>
In-Reply-To: <20261207-firewire-avc-bounds-v6-3-7a37a140790e@gmail.com>
References: <20261207-firewire-avc-bounds-v6-0-7a37a140790e@gmail.com>
 <20261207-firewire-avc-bounds-v6-3-7a37a140790e@gmail.com>
Subject: Re: [PATCH v6 3/3] ALSA: oxfw: bound the stream format entries to the response
 length
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

Hi,

On Mon, Dec 7, 2026, at 18:27, Maoyi Xie via B4 Relay wrote:
> From: Maoyi Xie <maoyixie.tju@gmail.com>
>
> snd_oxfw_stream_parse_format() takes the number of two-byte entries of
> a stream format from format[4] and never sees the length of the
> response. A count of 254 or 255 can read past the 512-byte response
> buffer. An accepted format is copied into a buffer of the response
> length and parsed again later. A count that needs more than that length
> reads past the copy.
>
> Add check_and_parse_format() for each response from the unit, at
> discovery and in snd_oxfw_stream_get_current_formation(). It takes the
> check for AM824 compound from snd_oxfw_stream_parse_format() and still
> returns -ENXIO for any other format. It returns -EIO when the entries
> do not fit into the response. Otherwise it calls
> snd_oxfw_stream_parse_format(). The cached formats passed both checks.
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
> v6: Check for AM824 compound in check_and_parse_format() only. The
> length check stays there, because the cached formats have no length.
> ---
>  sound/firewire/oxfw/oxfw-stream.c | 33 ++++++++++++++++++++++-----------
>  1 file changed, 22 insertions(+), 11 deletions(-)
>
> diff --git a/sound/firewire/oxfw/oxfw-stream.c 
> b/sound/firewire/oxfw/oxfw-stream.c
> index 5e36d7153a7b..29ce18d6cf5d 100644
> --- a/sound/firewire/oxfw/oxfw-stream.c
> +++ b/sound/firewire/oxfw/oxfw-stream.c
> @@ -484,6 +484,25 @@ void snd_oxfw_stream_update_duplex(struct snd_oxfw 
> *oxfw)
>  	}
>  }
> 
> +/* Check the format in a response from the unit before it is parsed. */
> +static int check_and_parse_format(const u8 *format, unsigned int len,
> +				  struct snd_oxfw_stream_formation *formation)
> +{
> +	/*
> +	 * this module can support a hierarchy combination that:
> +	 *  Root:	Audio and Music (0x90)
> +	 *  Level 1:	AM824 Compound  (0x40)
> +	 */
> +	if (format[0] != 0x90 || format[1] != 0x40)
> +		return -ENXIO;
> +
> +	/* The entries should be within the response. */
> +	if (len < 5 || len < 5 + format[4] * 2)
> +		return -EIO;

I prefer checking whether each format entry is supported, and simplify the
parser implementation.

> +	return snd_oxfw_stream_parse_format(format, formation);
> +}
> +
>  int snd_oxfw_stream_get_current_formation(struct snd_oxfw *oxfw,
>  				enum avc_general_plug_dir dir,
>  				struct snd_oxfw_stream_formation *formation)
> @@ -504,7 +523,7 @@ int snd_oxfw_stream_get_current_formation(struct 
> snd_oxfw *oxfw,
>  			if (len < 3)
>  				err = -EIO;
>  			else
> -				err = snd_oxfw_stream_parse_format(format, formation);
> +				err = check_and_parse_format(format, len, formation);
>  		}
> 
>  		kfree(format);
> @@ -555,14 +574,6 @@ int snd_oxfw_stream_parse_format(const u8 *format,
> 
>  	memset(formation, 0, sizeof(struct snd_oxfw_stream_formation));
> 
> -	/*
> -	 * this module can support a hierarchy combination that:
> -	 *  Root:	Audio and Music (0x90)
> -	 *  Level 1:	AM824 Compound  (0x40)
> -	 */
> -	if ((format[0] != 0x90) || (format[1] != 0x40))
> -		return -ENXIO;
> -
>  	/* check the sampling rate */
>  	for (i = 0; i < ARRAY_SIZE(avc_stream_rate_table); i++) {
>  		if (format[2] == avc_stream_rate_table[i])
> @@ -664,7 +675,7 @@ assume_stream_formats(struct snd_oxfw *oxfw, enum 
> avc_general_plug_dir dir,
> 
>  	/* parse and set stream format */
>  	eid = 0;
> -	err = snd_oxfw_stream_parse_format(buf, &formation);
> +	err = check_and_parse_format(buf, *len, &formation);
>  	if (err < 0)
>  		goto end;
> 
> @@ -746,7 +757,7 @@ static int fill_stream_formats(struct snd_oxfw *oxfw,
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

Thanks

Takashi Sakamoto
