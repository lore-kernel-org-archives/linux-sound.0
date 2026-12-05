Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.149
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796466802;
	b=dgFP7+JjKQheOQ+eSUapeHm2vIOYf7MtUJXpJryE9b+7xWajc+nl5HEE4NM0bTtKA3UM
	 TO+hK5sZarSYLVgCabhF7rOjdOHhtB7tHeMlOu62Gy7LVGqq5aA7rQOf2ohYHMmw6U8WU
	 hcnf7Jzp7HWbyUAGakAO1d2EQXsYIljmxWOBlA71q6B4OuCIcpb4DoVOvtnNJK6lDQKMT
	 dAljZN+s95S4iVcH/2BikMbmvmE1kLQ1M4yPdKCHxnAChuwJBoJMPfUg6DmxxeBQGgzMo
	 GeG6KQ6ghor1Ki/f74gmF4EatMJnbWGpMg3vSbXFayEgJa/L83GlJY5PYmUvGAb7OnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796466802;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=vMjqOq17LNXQ3SrZhgwm9xn2K+N4cVBR2fiM5Or/II4=;
	b=VFVPfYjk33ihAmfGogqSWPdIoK/jtzxB/3tuNZysjENACa03aaMxTrjxampP4svP8sLY
	 BpudNBzcfaMIewHbA2j2fV5Zn1rJLpScWRZHVtHTxpbF0RxaXgzNWg3ZNI50e0LSP2mb1
	 clupXoA86UmRDEIjR/06dRP+qluNLjOMu+cyIv9w74c32SqrHzBpuHuohdm7anvrdUpGg
	 pnVLZoBC5dIQaaADdMv3eEifjM8Ba3FtkWRLwnxJRxew09eu23LkgVcAot0AJ8fpMiUmi
	 Xip0+NeU5Xk+HhAsen/nrqLRDnB8yUQjAF5/ToNxAgtBXg1tRSJ0BkjIieDJAj4RTLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sakamocchi.jp;
	spf=pass smtp.mailfrom=sakamocchi.jp;
	dkim=pass header.d=sakamocchi.jp header.i=@sakamocchi.jp header.a=rsa-sha256 header.s=fm1 header.b=ZS1mdotg;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=aHVZ9To8;
	arc=none smtp.remote-ip=202.12.124.149
Received: from fout-b6-smtp.messagingengine.com (fout-b6-smtp.messagingengine.com [202.12.124.149])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2C68606A32F
	for <linux-sound@vger.kernel.org>; Sat,  5 Dec 2026 10:33:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2C68606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=sakamocchi.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sakamocchi.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sakamocchi.jp header.i=@sakamocchi.jp header.a=rsa-sha256 header.s=fm1 header.b=ZS1mdotg;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=aHVZ9To8
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfout.stl.internal (Postfix) with ESMTP id ECD5D1D00117
	for <linux-sound@vger.kernel.org>; Sat,  5 Dec 2026 05:33:19 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-05.internal (MEProxy); Sat, 05 Dec 2026 05:33:20 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=sakamocchi.jp;
	 h=cc:cc:content-type:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm1; t=1796466799; x=
	1796553199; bh=vMjqOq17LNXQ3SrZhgwm9xn2K+N4cVBR2fiM5Or/II4=; b=Z
	S1mdotgX6Tp58XXAqIP3/P9YOwEFlcxKSTEhtENyCe/QLHWPKFbLyJpvmwJHXTfE
	WFBCh3h2phRCZlbT8nY6A7ODxKafJYUCDUU/HVo9dp2qVSNzK5yxqGmfx5yWoMhr
	/d0nsnaJEPkq1LKxR0KZkw1xOqVac4hhQVD06a+hQrPwZf5lIp6sPankzMOldHj2
	3mmW95gNFxv9EAmuy9TVKYW4eYeYmutYE8IrN68TCJKGSBQUJkSOWOC5yjGHNHDg
	Mjh6BbEcdrD2G05jbwNRdHR2/J6COu/fiCiobXcJtepX8NBLLe7x93DF4/QH6+eH
	s7p4GDBxiJZy60oU+Ok+g==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796466799; x=1796553199; bh=vMjqOq17LNXQ3SrZhgwm9xn2K+N4cVBR2fi
	M5Or/II4=; b=aHVZ9To8Irb3aJllwfxMpqYqA8wL3koYfb+PK9wJ9eBXsbZR9XO
	7wqfQ9RCdxHmDEzSlVV1dUhyYyUNsKVrSmEW4ChGt4N9dH2AwRNt0U67s7QZp1pV
	aGEj+sYxlTyP7+xyQGP+bSY4QslVe0YQ1JhL9lhuZu40qEbkvBURg+ayxcIQyS59
	jw9uJjjq53X0ul6XZ2W66oOVcY1SkozWUS2JlkN/b7WIgWp3q8Cl2etE52/yJ5ei
	ymsiK+NhHT26+xRJumsBl1BFaLXUepI14r6sGDGfODaNgcew044BcdjihMAKPavY
	2356G3klrVMHh8zh1hjEi1igXxHNMDVlPdA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=sakamocchi.jp a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796466799; d=sakamocchi.jp;
	mf=PG8tdGFrYXNoaUBzYWthbW9jY2hpLmpwPg==;
	rt=PGxpbnV4LXNvdW5kQHZnZXIua2VybmVsLm9yZz4=;
	s=fm1:rsa-sha256:p8sMtlsiMpmYc4fZAGJfmsUT8whnclrCxCFz0fd/chKLGKW
	h7a3FF1oEmzkUF7mcQ/abbsW0W/A3skUaxuVVgSNc9ZuMCrtnO90rvMVh5EvsPI2
	SxfgrruNUJ8SOyFQRmwk4swZ0BDMVWe/kMux2QTQZoP2vWiDKwxIO5mVu0hlIX7F
	PMdm/z56lrG9Y2+u+TG0p6KPnRH/XyNxU4il4fKnemaKo8+Ao0bvxKzOT/wBxa3i
	/89Hc3f+5jeSXie93y0QDGpa3VJRKIRawSKHG9NTjEyIH0vYpWcbASuKTXMvYHIM
	+OXxmed3wFlvTaAKXcw/1ZnMYFjozHsQB/U45pw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:cVQOCXDKyx6gQtGGcigt4WbxcRyDWMnDcQXE4dnVSAo=:igs56NEnbOOQ7N1RwqKP3Du3/fFOdumJPfLDhcUNXvw=;
X-ME-Sender: <xms:bugTa1a5998xWJ3DNcE8nfAC5ssUyKi0VXsDWwYUAswAx-fLWtt_zw>
    <xme:bugTa1udMkDBuaYOZzCV2WX0498Q0PYMDS3pYdIVGAvzTxhPDzuxUXiOTWEnGgTxt
    Ds00vk5IzZOveJFJEMyV0CnhPlEzj3D3cvvI6Y_6pFtH_9ZjzYLCDob>
X-ME-Received: <xmr:bugTa_OQRi9eYrrAn8C5GlvCMI487KZGPaAym0i0urASR7rd9NRhyRCO11OYU3l1Ka24fnBqlCW7d27MwafJylAEamAwGw>
X-ME-Proxy-Cause: dmFkZTGwz8iiyP1EUPXHUIikxOzHfyGKb3O2lozv7pTL+bi/jNYj086y+iMKyV7AokpDsT
    HghMj642bXNx1Ibf3aF7UIJPPovVVB0MgPAvj4qgID7LRK9gpP2aTP/sF6ljpsK+0fvOTg
    hnuTCcqlgdYJ/5sdXswMdgS0U678x4gGB1k3usDzEBKuS6Z6m0M3uSJnVxxV/hrXaQWP3k
    JRRK1VB77aaD1xpRlAYV11KHs4ois5Sk6lyYSsFBn0D9jhP/y/o17+s9BuKiV1ZrvVt/NQ
    GqcHJHQL3mRfPH4Rgb9J0N7Fxl9JbidArPm1Lzbc29GZnQHiaJfxCpjW9ot6ulcf8kS0Xg
    KiG2MuVPy6flX3MHJIljiVbQmr1V7yJ2r3C1mlK2BfSpjoDr5xQ2uMgGMucbwdWPcCAFPA
    owcS5Zx+CSNo2W7JPYViR/ZdZWpXTpv2PMAABm1Tu0ud6PGToOs/cXUi5w5EEyN7AEagUg
    vL0UZ/BFXemA2r0rJfJb5oHnLnwMQCGK4NeUFol1h2KK9/lfywVcL1GJ4f8aZR+pEIUr8P
    8RSh8Xk3VFNEeF1Z1xbo32G+PdMoBtbpWwRBZHPo8l4xI85Y7T+B7uYPdkQgXfduOL5ZgR
    tXgalyyT6SJZHAslTwxnXTcvjp2so2qonDOIn5BZaH21H/n0YtKBU2NJulQQ
X-ME-Proxy: <xmx:bugTa04oenBv49wqGvpuvZSRNGVODpDWxa3TmT9uupDWjRhdvKNrVg>
    <xmx:bugTa9SzKX58zmcRgn7VrRPdhlju-HqOB1oMzTxAu_xyU2n3KFi2-w>
    <xmx:bugTa5ANkM2Ul2Z7So2jSzG20gpaeHgqRjweFZMznfJcP7-MUCP-4w>
    <xmx:bugTa1ECiT6ZUoPYo6NgStN0FYx9wZr5UDRkJT4QGjwopawiK4FRkA>
    <xmx:b-gTa3w2MotczJwPxSBS-lmJVBSBZp54ZRsdGau08JC0LaFnbknaKK0v>
Feedback-ID: ie8e14432:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sat,
 5 Dec 2026 05:33:17 -0500 (EST)
Date: Sat, 5 Dec 2026 19:33:15 +0900
From: Takashi Sakamoto <o-takashi@sakamocchi.jp>
To: Maoyi Xie <maoyixie.tju@gmail.com>
Cc: Clemens Ladisch <clemens@ladisch.de>, Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>, linux-sound@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v3 0/4] ALSA: bebob/oxfw: bound AV/C response walks to
 the response length
Message-ID: <20261205103315.GB64746@sakamocchi.jp>
References: <20261202070452.732525-1-maoyixie.tju@gmail.com>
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
In-Reply-To: <20261202070452.732525-1-maoyixie.tju@gmail.com>

Hi,

On Wed, Dec 02, 2026 at 03:04:48PM +0800, Maoyi Xie wrote:
> The BeBoB and OXFW drivers walk three AV/C responses by counts that the
> device puts into the response. None of the walks is checked against the
> length of the response. A count that is too large reads past the
> response buffer, or later past a stored copy of the format.
> 
> Each patch rejects such a response with -EIO. A complete response is
> handled as before. The formats in the Griffin FireWave dump at [1] pass
> the new check. I found no such dump of a BeBoB device.
> 
> Found with a CodeQL-based static analysis tool that we are developing.
> Each case was reproduced in a userspace harness under AddressSanitizer.
> Not tested on hardware. Compile-tested with W=1 on next-20261116.
> 
> I used an LLM to help write the harnesses and these patches.
> 
> Changes in v3:
> - Patch 3 checks the entries at discovery, as Takashi Sakamoto
>   suggested. It no longer checks the cached formats or stores their
>   lengths.
> - Patch 4 is new and checks the response that
>   snd_oxfw_stream_get_current_formation() reads.
> - Patches 1 and 2 are unchanged.
> 
> Changes in v2:
> - Patch 3 checks the length in snd_oxfw_stream_parse_format() instead of
>   a new function, as Takashi Sakamoto suggested. The stored formats keep
>   their length for the later calls.
> - Patches 1 and 2 are unchanged.
> 
> v2: https://lore.kernel.org/all/20261130104949.2216908-1-maoyixie.tju@gmail.com/
> v1: https://lore.kernel.org/all/20261125121238.1602172-1-maoyixie.tju@gmail.com/
> 
> [1] https://lore.kernel.org/all/543FD6AA.5080004@sakamocchi.jp/
> 
> Maoyi Xie (4):
>   ALSA: bebob: bound the channel position walk to the response length
>   ALSA: bebob: bound the stream format entries to the response length
>   ALSA: oxfw: bound the stream format entries to the response length
>   ALSA: oxfw: bound the current format entries to the response length
> 
>  sound/firewire/bebob/bebob.h         |  2 +-
>  sound/firewire/bebob/bebob_command.c |  5 +++--
>  sound/firewire/bebob/bebob_stream.c  | 15 +++++++++++++--
>  sound/firewire/oxfw/oxfw-stream.c    | 16 +++++++++++++++-
>  4 files changed, 32 insertions(+), 6 deletions(-)

For ALSA oxfw driver, the length and format checks are required in the
call graph from snd_oxfw_stream_discover(), while they are not in the
other call graph, since as I notice.

I suggest to have two variations of the stream format parser; the one
implements what you want and format check to make the format cache,
another simply parses the format cache to fill snd_oxfw_stream_formation
structure.

> -- 
> 2.34.1
> 


Regards

Takashi Sakamoto
