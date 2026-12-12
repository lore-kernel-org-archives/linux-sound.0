Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.150
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797038705;
	b=pFIjhX+3rWKoZM5/1yOiHdt6P7/7M4gUmzvyuEIdwRnhQr5Yhu9IIHhlGGsrePc2c6to
	 /NlND8nnfFiX1YdAKVwlYbiDPB+XxALdg5HKujlN4u0XFNBeqf/WXeVRO6r0AGBuhNaUy
	 +GMTpPoV0mtozSZZg5XqQT1wESwMheHwwG2qLSsN6sGCU2W7l5thOtaXbEQb/buKYWmQz
	 PnHP0KrGyTgW6+buawQs//Q7TXCd1TcXgdEGdlVZ480Gf4J4nlIuIIN2zcGf7C2ayknqn
	 uEBxczSR/abS5SnVEJpsWf+QN9n6SDqnZjs++xfm7b6gWGLehcat4hTBrBRPNg/mQyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797038705;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=LHpuarVq2OqfHI12El/6fElG8bl4FCs2aDXezLs2YWE=;
	b=XmCAmG/+Ck5sFudqlsvE5xl20bKcWSnxqOJ+ZhV0dWLEpNzS2H+xQr2iwU9eQ8SnEMgR
	 VnjFtnhPPEy9uUATAeuRvRdSP6+UiTNt66u6pAUoF+m87LjhBj+eGdJ3CUhiWyR7/zi3C
	 b1VVxIPa3MSFjxwqkB+ZmMujSMk3ZhlKDLvvipgeFYH69HTDSLMdRoqiKeMKFI111CDTZ
	 PfB3WDuVl62GyOKMAYgqz1TLVMaPoK8uINDPcMYa8x6JHROD5JdUA3KGCngkL7tTVB5sP
	 n6ZhT9PLQZj/+aVK8PuFTfBKAbGbNwDAVIGqKgqMh917Z2KuftNf6+RcKTpX4VHGZfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sakamocchi.jp;
	spf=pass smtp.mailfrom=sakamocchi.jp;
	dkim=pass header.d=sakamocchi.jp header.i=@sakamocchi.jp header.a=rsa-sha256 header.s=fm1 header.b=g+l4z8j5;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Pdoc9wFm;
	arc=none smtp.remote-ip=202.12.124.150
Received: from fout-b7-smtp.messagingengine.com (fout-b7-smtp.messagingengine.com [202.12.124.150])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F90D606A31A
	for <linux-sound@vger.kernel.org>; Sat, 12 Dec 2026 01:25:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F90D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=sakamocchi.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sakamocchi.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sakamocchi.jp header.i=@sakamocchi.jp header.a=rsa-sha256 header.s=fm1 header.b=g+l4z8j5;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Pdoc9wFm
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfout.stl.internal (Postfix) with ESMTP id 987921D00246
	for <linux-sound@vger.kernel.org>; Fri, 11 Dec 2026 20:25:03 -0500 (EST)
Received: from phl-imap-06 ([10.202.2.83])
  by phl-compute-10.internal (MEProxy); Fri, 11 Dec 2026 20:25:03 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=sakamocchi.jp;
	 h=cc:cc:content-transfer-encoding:content-type:content-type
	:date:date:from:from:in-reply-to:in-reply-to:message-id
	:mime-version:references:reply-to:subject:subject:to:to; s=fm1;
	 t=1797038702; x=1797125102; bh=LHpuarVq2OqfHI12El/6fElG8bl4FCs2
	aDXezLs2YWE=; b=g+l4z8j5vnTdStcqnbl379vJl2euMKgivx6NZ8zIBCw3+reb
	1a6hY2CQtbjDW1Yc+z3cE2NsJyshkG/kdNJ8vVWYUXfpa29T7vwuLky6kixAqUgJ
	2PFR+ZKeVOUMO17bAqIynX1SCkeWAwzwbZEKdAYCIVjE9V5ixMaJdAYAXnAnnpR6
	Fi9OnT8PEzfcq/yYeyF9RavOrSIcQMSn1IIDJdsOX9nRiCO9CNNlR/cEkLaleL+q
	gSohZsFMq8tgqSZxuikahgUNvmX5Aqjmnsj0WSiC5NPbj8edE2ybMODrf5+3pnJC
	CVmCY+MwGIOs6Tn9uyG+0YY11TLKS8a6wLvNVg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797038702; x=
	1797125102; bh=LHpuarVq2OqfHI12El/6fElG8bl4FCs2aDXezLs2YWE=; b=P
	doc9wFmOidMlOthJwvDSo242kWdz5E8ekYdei3QnbA3hVK6xoc9VP0LML3TQkn0H
	B8+sIAe/WV37k8hriTXvHnZugA30RNLlqYK0pPdpQlx40C/VchxIWBKhA3u0rN5R
	yfYsS49ukIS6QbfIjKKoPzGip6//IIgGVRXy9ZAcIGC/HQPounQLdFZKLtUvU5zx
	A9hqZFitl0LyoHZLm1XgOTIeBH3gCt4vkgYHAjvlQWcBm2XEw8GHLO8lp9V6k3Ua
	pgRWnJaIorT4j1cVi5OZumXkBe0pZMQNtQXJ+86zkcz5R1dc1uvBuPeNvaxIrTg8
	ZJHsjnpFCA1LXJgR/kKFA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=sakamocchi.jp a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797038702; d=sakamocchi.jp;
	mf=PG8tdGFrYXNoaUBzYWthbW9jY2hpLmpwPg==;
	rt=PGxpbnV4LXNvdW5kQHZnZXIua2VybmVsLm9yZz4=;
	s=fm1:rsa-sha256:CLlSZhea2W5jxPtVN7XVkTzX1rAGYOAFLTZHZgLYaRh1v5k
	hi/8d+Zwqt70kzZuBlm3FrtzkPj1f7KyFKUq4ilIPTKzXSNLyjJrwYhUMWO4B/tJ
	7ar3+1SasylMAhpML/Bae++FI9qmyWbY6m3wdXxvFqE9Fkuvj80NrRI5UZSlV4f/
	9Xmvsrt+1Ju5Xi3CBRExifm1zGmU9Yo8WxzaNzM50BizkxoUhagmKw3gDJkvwhac
	yhlrqFIrFe+Jj6fD79p+j9BUTK3yPkfHwMlCs18hHuAopmVH4+POgczBloMCOOZd
	X+JpZ3ZxNtBkJZJ6+V4ez4+KTiwvx2M+YCekpMQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:1mXdzccA1ze3P95XpAOczhqDSGxzTi4jLEtCvwEy/9Q=:xJ0uJegCViVKS6InBngaN+P1UA+zqgjrHig9VkLDNT0=;
X-ME-Sender: <xms:bqIca7obA86hPhsj8lcc98jcV9cM0xk2EOBhnGNljo2RtXOYGvM_EQ>
    <xme:bqIcawe-QjlYiQ3CXYh8UZH1Syxbc8Nzq4Pk7OxEozhYHbv_9wQ_15hbKssvtMXHM
    lOYF4QbQ-JEvSGQGbBg6OLioxa5tqLuDbvFc1-Vg1zXnitVR2suwK3u>
X-ME-Proxy-Cause: dmFkZTF//Uj9RWa+MU681DIXJpDEu4jfAq32LavIa0cltB7cwZeR2fXM9RSV0oXR0sDEke
    VP8VarpQm26QWF+NHDyDGyZdxm6aKXvBfWhwQc+5cRZrO+7heif0FM2EpU8vKUqVZBmPEk
    BDXBguW3LnDmHtwTud4mZJCtxBz5a28jjQOWWp2mJdN2g7y0GiELHgB/EPOXONKAowwy7W
    kaU2f0vralu47ar5QSZPQKBNRIsyBSOfJDdG1x1qNCm8NPN2rrjhjZP2kQk+2S+72ylJkm
    NXDb3UIepDQJ9lvlFDlxOd9Riq/Ho3kuebqo4c8k0mbH+4xmWtq6uoGJRFMyJedf+zymWU
    wZqR4rDgXOfROLah8SfwGNHfMiinkhq/7y/BggOik3x1F4OTQ+af4pcM0M47uL+R7Zz8yO
    i1M/0lGeJy9K+zUgovCC26g8upo43KB4rTPAvz9wmjtKwfisMCDscanS9RTQRR973H94ZU
    Kd9t5tCFZMJ6FISGCffpn/6voa8uWismPIWYk/7Axat5IHBLVUu09KfciDf4q2VIsOpmMr
    fzw46BwyIXPLi9JgGNUC2pwB6LD5kg7WJOXeRmA2tqpZj8dx35htvjUJc1bepS43z90DO/
    NeWcexxMp2FlEDP3mqdd435iFOdqpmZAbpKEplxzZqid27Z/Z13N+TWV4dbQ
X-ME-Proxy: <xmx:bqIca5uMkUBZHKz7D-T14k1aXg8sLzkCgpgsrhxqR13_NQrCEHNOaw>
    <xmx:bqIcaz9K0dD6-WWwAPRtG1aH8Featln8bW1GUl4BZYaAURr4vqIt8g>
    <xmx:bqIca83z-jr6_P8WxAdvbgdXMhH2ET78HoUnI9BGKbmuytPnJ2JJaQ>
    <xmx:bqIcawBW3B5n2xrXSFX_MsmfsYDoGfG3pC-J9xeJbKqBmcHJw8Q1pA>
    <xmx:bqIca0TXSqOkhvFY8Gli-yF6VD5HZWo5BzCVKzjcYERr3_XlqCjx_I5R>
Feedback-ID: ie8e14432:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 66C7F2400098; Fri, 11 Dec 2026 20:25:02 -0500 (EST)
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
X-ThreadId: A7tPL8t2q6Rw
Date: Sat, 12 Dec 2026 10:24:42 +0900
From: "Takashi Sakamoto" <o-takashi@sakamocchi.jp>
To: "Maoyi Xie" <maoyixie.tju@gmail.com>,
 "Clemens Ladisch" <clemens@ladisch.de>
Cc: "Takashi Iwai" <tiwai@suse.com>, "Jaroslav Kysela" <perex@perex.cz>,
 linux-sound@vger.kernel.org
Message-Id: <aea5e2b8-ef5d-47da-8053-b3c6e5fcc2bb@app.fastmail.com>
In-Reply-To: <20261209-firewire-avc-bounds-v7-0-f7676b006292@gmail.com>
References: <20261209-firewire-avc-bounds-v7-0-f7676b006292@gmail.com>
Subject: Re: [PATCH v7 0/3] ALSA: bebob/oxfw: bound AV/C response walks to the response
 length
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

Hi,

I'm sorry for the late reply, as I'm traveling until next Monday
without access to my development environment. Since your
proposals do not seem to address a critical issue, they can
wait until later (perhaps after next merge window, depending
on the sound subsystem maintainer's schedule).


Thanks for your patience.

Takashi Sakamoto

On Wed, Dec 9, 2026, at 16:37, Maoyi Xie via B4 Relay wrote:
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
> Changes in v7:
> - Patch 3 checks the entry types, the rate and the channel counts in
>   check_and_parse_format(). snd_oxfw_stream_parse_format() now only
>   fills the formation.
>
> Patches 1 and 2 are unchanged.
>
> v6: 
> https://lore.kernel.org/all/20261207-firewire-avc-bounds-v6-0-7a37a140790e@gmail.com/
> v5: 
> https://lore.kernel.org/all/20261206-firewire-avc-bounds-v5-0-90b1f7e5ac3d@gmail.com/
> v4: 
> https://lore.kernel.org/all/20261206-firewire-avc-bounds-v4-0-d90e91e0088e@gmail.com/
> v3: 
> https://lore.kernel.org/all/20261202070452.732525-1-maoyixie.tju@gmail.com/
> v2: 
> https://lore.kernel.org/all/20261130104949.2216908-1-maoyixie.tju@gmail.com/
> v1: 
> https://lore.kernel.org/all/20261125121238.1602172-1-maoyixie.tju@gmail.com/
>
> [1] https://lore.kernel.org/all/543FD6AA.5080004@sakamocchi.jp/
>
> ---
> Maoyi Xie (3):
>       ALSA: bebob: bound the channel position walk to the response length
>       ALSA: bebob: bound the stream format entries to the response length
>       ALSA: oxfw: bound the stream format entries to the response length
>
>  sound/firewire/bebob/bebob.h         |   2 +-
>  sound/firewire/bebob/bebob_command.c |   5 +-
>  sound/firewire/bebob/bebob_stream.c  |  19 +++++-
>  sound/firewire/oxfw/oxfw-stream.c    | 122 +++++++++++++++++++++--------------
>  4 files changed, 96 insertions(+), 52 deletions(-)
> ---
> base-commit: 9cef9067672e1bdd71b397264d03515ffed099f7
> change-id: 20261206-firewire-avc-bounds-3d4723aaf14a
>
> Best regards,
> -- 
> Maoyi Xie <maoyixie.tju@gmail.com>
