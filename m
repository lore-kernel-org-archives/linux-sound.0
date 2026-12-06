Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.149
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796520172;
	b=cwG28tJX84GzE19cy/zHAi4S95nI9Uf/a1YexgI1doE20ohArcfxeMXncc4hZlqnAtq6
	 004ij1d+632Uf0JsYfy0Jvbny4zPR0j4PLpGNfB1hTKVIy8Mq7WeJ5BGgA6gt8HC5T466
	 jFAEhAu6dE61Atk3Y290K/L/0WqhPHQA+LoRf+d0VljPGwIt4dXN+ctFYs/w8RIEvZqHu
	 +XhvWSI5YGnYkUrebz3BS6edUU+Kd6dBoBWB1MzqpQ7gxIUd5vK5MJ400UyVyzu6WPTg6
	 j7yeXPzjurK5396wNnTKsvulpNKaRdTajRruyRcR9HzVSn1o+dFvtfN8CEGT9pF479w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796520172;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=JsZO1QOvDnrIAD1dJp/fgdkcQywE6i7NWIMLXhAp3f8=;
	b=TMcnrKA6AhAsNgjkK3lJKpH5u76SlMAGTcPuHhjvX6pV3mwOFVtvYE4gboM64Ib44BAK
	 lR7/lLd8HoeBCZMWieIC7MJSmJ9aR9XxLPkOvEd8PDhrpaVsW2qBaItIdFY5qDevMf3Tj
	 RegU33syWKyxmpS5TnHl4W39htj+aVXOR0aF5Ik0++bhVn/Qs8zYkJv6UoHow4HbRFY/K
	 +gqMjGKHdbc21xE8dJ3AY0bL57BAjpP30cxjVzrBEwzYBRbGOQJKtSKlxeVMv4S2iNIHA
	 imd2SVxCG2X/TBt051FRVLzePDUzhCJUW20UqFTCgp42fc2SIYUuLCDQsS9JAiewt0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sakamocchi.jp;
	spf=pass smtp.mailfrom=sakamocchi.jp;
	dkim=pass header.d=sakamocchi.jp header.i=@sakamocchi.jp header.a=rsa-sha256 header.s=fm1 header.b=DoGj3RDq;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=ctagzUPc;
	arc=none smtp.remote-ip=103.168.172.149
Received: from fout-a6-smtp.messagingengine.com (fout-a6-smtp.messagingengine.com [103.168.172.149])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0726B606A31F
	for <linux-sound@vger.kernel.org>; Sun,  6 Dec 2026 01:22:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0726B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=sakamocchi.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sakamocchi.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sakamocchi.jp header.i=@sakamocchi.jp header.a=rsa-sha256 header.s=fm1 header.b=DoGj3RDq;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=ctagzUPc
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailfout.phl.internal (Postfix) with ESMTP id F3659EC02DD
	for <linux-sound@vger.kernel.org>; Sat,  5 Dec 2026 20:22:50 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-03.internal (MEProxy); Sat, 05 Dec 2026 20:22:50 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=sakamocchi.jp;
	 h=cc:cc:content-type:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm1; t=1796520170; x=
	1796606570; bh=JsZO1QOvDnrIAD1dJp/fgdkcQywE6i7NWIMLXhAp3f8=; b=D
	oGj3RDq5qVn6NJZG0jKuQ9FBnnb9mvEuIaW3Q10KdGCAV3ZRwD9rroaBhiqLsPiS
	AmtzE2IQzWHToR2P19OsCJ53al79sU01kFJqqVvzxugr1vwol4SIibPybK8wWVv9
	+B0VHZPw/GSSBSLYkMAmVJl49gxRk/n4KlcLDOglDPZO3GIUOQuL0DtRGWHIiHZm
	ets5fmR/G+HCxxypZAjlXw7eF2I4cnzvNCWpL/lhjXqsGsnoJ6ljsYcCfs05wIfh
	KnngbSs1red4gt5FS/iLuwvo+JrN9bjCVErSHmoAJZGt50CMLnwIBkTbr/mHkAVl
	YLQVFCv78EgG8poshXnhQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796520170; x=1796606570; bh=JsZO1QOvDnrIAD1dJp/fgdkcQywE6i7NWIM
	LXhAp3f8=; b=ctagzUPcHdXUku6aOSuHG5uKg6t3jNnzL9nEN8ZTqsh5vJxEiIk
	t4BJm13ivapQiOs/QHTcNN9wI6Wl3IauK4wQ8nZdF8zLQ2MaPXY9szXCdUgJsxmq
	x/pYBjiDlc89IdMcZ9DsrxNzMpvaU8iEOlADncCJ2fU0Q/FBkiBcn+M9tvgmMVi0
	gtWy4O5sBwTvw9SOHNO0MiCtUJ8jv7mUNxLmEcMu5qGH9FzmaMm/dVQgZHtHgDyY
	UUKaAKa5aY/+qky3JuavorJeVQZkvPnJDwXEfQOWY/6v3Y6j4rSRGjNo6zrEz7Fl
	RzPg4eUUV1OsH58vYBhCan9BBF/Y0VgVg6A==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=sakamocchi.jp a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796520170; d=sakamocchi.jp;
	mf=PG8tdGFrYXNoaUBzYWthbW9jY2hpLmpwPg==;
	rt=PGxpbnV4LXNvdW5kQHZnZXIua2VybmVsLm9yZz4=;
	s=fm1:rsa-sha256:qRdCLQwIn+VNIubxM4PAbSv/1s10qS6+OYKLPOoNqiDqU6R
	Hr1lwxwVQj+RF4qIxz01J0CdGkXW+3hVyF7BhCt3gSIZqgYh8GdVYP2qOZ2vYWIo
	2wuyXKsNgpUA9h2aUWRiThhHqgpWqau6j2u+AT6D8xttHfGJkeIWuQwEjA/KOpcp
	PeK0LuEamCJyQe9y7gVSV3lrK+vSyYuQYt5vm2scMD0ZGrJm706n9iS2f/S/cJcg
	evGy7pfI3zUd+vSxwSso/lucyq3ZK3ZKdLXFZAnAH9iOeAk6uKSxWCsPB3knjX4W
	iX0a8KLvdtNxzdNdgf9OvIy0oFiQGI/zJ5enLaQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:+ROn215NuiWXxG0wa/meG1HbWp0ad6AAbmNIpeATZyc=:Z8ugjBuDXVPxf0qNu7q0UeCUW04KwDiPL1OM4vIy5/8=;
X-ME-Sender: <xms:6rgUayzqtZLctOxVWIz-3BqbrFyPzs700nrvGvZYBjCLNovT-qs9bQ>
    <xme:6rgUa1IjlQt-um0DyQUgMrOvKmKH4I_1ct_IsgGzQail3lZwwNHV23S15SDj3_rp-
    6hRn3hrDU3JiClV0la_VtdEbcGCONCy4G6WArx8RJDIhs7VXyqh4IMy>
X-ME-Received: <xmr:6rgUa8pI5jqbTPYuZfW5s7oFD49irB7tdSVJEJjcG8a-d9ouvMR4UxMijunzOfysNHqi2qls2bxNgl2hyoqM6xpcGWWDJ2g>
X-ME-Proxy-Cause: dmFkZTEzCGgb6LcXLnN4qJWiRwKuQLTj7bdn8Ioo89VARLKdfgTzXvyD0sNpZf69Wo0DWX
    nBkvHHtLAPYUKD/fa+rp/nCWAjfSneVx++egDFB7cMrSgKddFgI4H/m36hYrBUUX/bfkay
    0yVdFvHP9DVjMWuZVJ/RCAFwrbnrYu0Fmjt/P2iYCo0etpUUWOE/ozr0t6umuNd5ty6iuQ
    wXX/Xf0mDtRu2DmC+oeaozZ3g/+M79rEmeGRao6pvLwsff7mHmKt5aiMhTlGpEhBeUFH8b
    cDyb6YXh4fGsMc4hwiSDk/NWh5wb/v+Sv0AZFua0lIZddc0jiZQTGpvKym1aEnERfWByYP
    ckZpN9CLIdB/8f05TwkITgtVpw7ifa91Gmsvv/bnZFl/RqHktZHGhS+/6dM/12YwXzcNyo
    EXCi2eoDcYkbOyqHAhpdPHNKGvVnN83/xHLvXcbKgWsumJlOWeCtKQw0cH77VeVnpgiXkQ
    uVvpSv8Lfq/hb4bNcnhyUMilsM1WRnarv4puoZ42DLDgu06eM7H5lFQFB9VyQJy+NrDYA1
    00HaZemBWlRN2uB3lfKzUEKqxJxYqQQjyAgfAiEptDxVh6ioCA9qO5UZUHyRsLCtDSUdzd
    Vh91U2nTq0TZNgraXHXkSP6h73lXec2jB+9O1D5wd/306S2rVi0xYQ84vrUg
X-ME-Proxy: <xmx:6rgUa0KkS8UNCZBqZ5vGdE7mP4ChpEbZmcIEc3iWdgy_icCIv657sA>
    <xmx:6rgUaxT5tdQm77uzBIemQVLCLsTg_FveWSMk9Rtvk2PRLJzCuqDqbA>
    <xmx:6rgUaztfrwm6i0CZlCZ7JxLDIz3VXWIYjz4anv6f5PHAPkZa1VTwQg>
    <xmx:6rgUaybW1_k62ZA5KxvHL9ZYfCYJBIFX2VLaYR2vtvHpA3_jvidNMA>
    <xmx:6rgUa0ZssgmPybc2PD8DYXPOwgHD6ui-4R8YrVctj8qYISHM9DpMkDVD>
Feedback-ID: ie8e14432:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sat,
 5 Dec 2026 20:22:48 -0500 (EST)
Date: Sun, 6 Dec 2026 10:22:46 +0900
From: Takashi Sakamoto <o-takashi@sakamocchi.jp>
To: maoyixie.tju@gmail.com
Cc: Clemens Ladisch <clemens@ladisch.de>, Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>, linux-sound@vger.kernel.org
Subject: Re: [PATCH v4 3/3] ALSA: oxfw: bound the stream format entries to
 the response length
Message-ID: <20261206012246.GB93461@sakamocchi.jp>
References: <20261206-firewire-avc-bounds-v4-0-d90e91e0088e@gmail.com>
 <20261206-firewire-avc-bounds-v4-3-d90e91e0088e@gmail.com>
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
In-Reply-To: <20261206-firewire-avc-bounds-v4-3-d90e91e0088e@gmail.com>

On Sun, Dec 06, 2026 at 01:14:05AM +0800, Maoyi Xie via B4 Relay wrote:
> From: Maoyi Xie <maoyixie.tju@gmail.com>
> 
> snd_oxfw_stream_parse_format() takes the number of two-byte entries of
> a stream format from format[4] and never sees the length of the
> response. A count of 254 or 255 can read past the 512-byte response
> buffer. An accepted format is copied into a buffer of the response
> length and parsed again later. A count that needs more than that length
> reads past the copy.
> 
> Split the parser in two. check_and_parse_format() keeps the format
> checks and returns -EIO when the entries do not fit into the response.
> It parses each response from the unit, at discovery and in
> snd_oxfw_stream_get_current_formation(). snd_oxfw_stream_parse_format()
> only parses the cached formats, which passed these checks.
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
> v4: Split the parser. This patch replaces patches 3 and 4 of v3.
> snd_oxfw_stream_get_current_formation() still checks each new response
> it reads from the unit, now with the length check too.
> ---
>  sound/firewire/oxfw/oxfw-stream.c | 47 ++++++++++++++++++++++++++++++++++-----
>  1 file changed, 42 insertions(+), 5 deletions(-)
> (snip)

Perhaps you should follow the advice from Sashiko.dev.


Regards

Takashi Sakamoto
