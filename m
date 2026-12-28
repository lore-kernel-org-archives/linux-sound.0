Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798440381;
	b=EnnFpgWw8VfS+8ecIMz1bmlzTi1TdaDFM0CITvjP0sIz1e/bfg35g5Qm0nBcnhyr8ErU
	 wBTZKkaFUQoczVgYKO/OlqHgFfYAPnhPd5+UdgHz+aVkF/MBk6RriwpRLoeRO+kSRuuj8
	 J+gP3WXv4rXylinkaOxCkt7XjDVB54kyAuCDDgVjIyy5wIWOHiNcjjpUIwecBKP94mLMY
	 713IBfY6ypqmzsb9kXL69qV0gOEFTOKSM+Q0bxzdadlRzouaszj1Tfp0hifDS/y8Wrfim
	 23+t5LLtVaejDuBtrnptBEDAbaPyPu03CUH8pjY3U+hHKz/mwc4ycIoimaTBEeFs0LQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798440381;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:To:
	 Cc:References:Subject:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=aejBOzHrT6SgcYlHI5bEMHIX+5yVHaXst2w468bwqGQ=;
	b=qpguZYw6UUplfoR/1TJar7/nQQU9i1myvTRZZvxnknEq1zrbXuyXQn3asWIiOM0o/dCo
	 0hruMu659Ywq7XokgOOkdszXjpdGDqHxBjRoquEMkRArp1GQe8H67Sn7/sppTH/X0t9Sv
	 gaytxn88OeRb9NpqtdmqBBmczCEMotU53AlAJ2Dryhtpf7SjlmzYlmE8rJIhcK6oh6YYk
	 +VKkIOo5+SdhbGNf77+ULk6BJ6H4d0sz1RLLlEi9BQ5Tx+MuTXAejCqFIujO2uom/ngGV
	 mjiLWf1uTwJaz4T90OdkNEFjd0B8zclB2B6UZWn4hY58DEz1mUjTrTRkdyw7uEIFjtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=web.de;
	spf=pass smtp.mailfrom=web.de;
	dkim=pass header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=l2DFeIC1;
	arc=none smtp.remote-ip=212.227.17.12
Received: from mout.web.de (mout.web.de [212.227.17.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 468DA606A691
	for <linux-sound@vger.kernel.org>; Mon, 28 Dec 2026 06:46:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 468DA606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=web.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=web.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=l2DFeIC1
DKIM2-Signature:  i=1; m=1; t=1798440378;
 mf=PE1hcmt1cy5FbGZyaW5nQHdlYi5kZT4=;
 rt=PGxpbnV4LXNvdW5kQHZnZXIua2VybmVsLm9yZz4=;
 d=web.de;
 s=s29768273:rsa-sha256:bvEpJANheZqcX0rqTHJ/SU8ixa31
   hRgdhLdfbOCEQdCHo4ju0HUzR3mqqQfbFL6E+a4w8ZHlYuwIUZ5jLpxFw30R1M4sVBBVJee8gJW
   psqzWRLqfQoykBGAGCWH0tj6ZTx1fYYxnul4wdLtRFlJs3Q4zz0sTlIBgubcSox+7trFvFQWOQz
   +ij3tJVfbNTQ9NHmwT5tL4vMr5f0rXcxm4bAAvmoPAEVgB96FtnYAMf1x5yYHSSMy1Cx21OuZeV
   iXub/pQB08CCJk2Q38pomZ4DOi82XZEPlXSeFgMC9R3efd/TQQgSsJntYzIPZQznZP/uBMtJ3Hl
   Yy66LxIw9zFKcw==;
Message-Instance:  m=1;
 h=sha256:
   2Lt+GsWIMOqYCgKHT03yy8kUbqemSImnwj1KaGjrGis=:
   RglkydvBiQslEsCmPNf99JbfGG2gUxsJHQTKuL6gYAc=,
  sha512:
   PU+0EUogGzxZpRvcZoVjuwfMY4lVs2Vl+RE8w3FNt8X4xmab/XPz+LimZPfdseF8TuJ8z/RQDh7ZnwsMXZsZVg==:
   ytNJ9UxqWzTz4Tyy0zd5WVrcG8hKDyEvS8Jq4HAIwK9/Cb6/nFLd/whpJC9qoxJNoJwINSLobtvAc1uoClMfIA==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=web.de;
	s=s29768273; t=1798440360; x=1799045160; i=markus.elfring@web.de;
	bh=aejBOzHrT6SgcYlHI5bEMHIX+5yVHaXst2w468bwqGQ=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:To:Cc:References:
	 Subject:From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 cc:content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=l2DFeIC13HRUi75yQuO7T6VPNCuW8hDnjIYwSAr3iPAElYYoxdYf7IYsxd7pSZYE
	 PL310WnChNuz5ETROckrNrwA0J8F2vr00LeZAYikiGxvNHyXzbyj8GcqX+otSHWSo
	 g8JLhUXm2rBJbFrF8KIB9xppLES5hk+9zoZ8ouPWkow+zoFlng+1LopiPEfR+3rWa
	 O5XLROH4Cg9LwKhJGeF+4ymr38AlCQ/CVP+RVsae+X5O/PPPoJmvMtmjG+f3vhOW0
	 c6i42hDxU31DSAgt+I6l19KOMIAQcnETwDjezJtFH48Sqex6HdtgBFUULEcetYrK6
	 wQ9I18GCoRBxVS+FBw==
X-UI-Sender-Class: 814a7b36-bfc1-4dae-8640-3722d8ec6cd6
Received: from client.hidden.invalid by smtp.web.de (mrweb105
 [213.165.67.124]) with ESMTPSA (Nemesis) id 1MdfCN-1yHgE31YCP-00gHly; Mon, 28
 Dec 2026 07:45:58 +0100
Message-ID: <288a4113-7b59-405b-a884-e743613794d2@web.de>
Date: Mon, 28 Dec 2026 07:45:57 +0100
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: 2704706375@qq.com, linux-sound@vger.kernel.org
Cc: LKML <linux-kernel@vger.kernel.org>, Jaroslav Kysela <perex@perex.cz>,
 Takashi Iwai <tiwai@suse.com>
References: <tencent_F19FDFB95AF76282312A257932571DCCEF05@qq.com>
Subject: Re: [PATCH] ALSA: hda/realtek: Fix speakers and mute LED on HP ENVY
 13-ad1xx
Content-Language: en-GB, de-DE
From: Markus Elfring <Markus.Elfring@web.de>
In-Reply-To: <tencent_F19FDFB95AF76282312A257932571DCCEF05@qq.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:E/3jTsyeGkkFclo1o/NJdQ63c45NCDN08ntYn+9sZsmXz8UVT4B
 jeqs77Jnz65adhMrOIhVIUpCYNpT5H/GyVDQe0rxM+/JvTBzm77IbgLa1e+guly1XKFBbCR
 Mrf8j2M1oFOiu/BLJMMXKQnjXCVr8AY1VrcoTorbRKH8ztHGc+ekQCdKMpB4vjwhYvN39KJ
 Ffzt4H6y4vKvJhd4YF1vA==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:wFqBSHKOjro=;VYavopqly8LegE6CG+uXkB2QaER
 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

=E2=80=A6
> Signed-off-by: Superboy188 <2704706375@qq.com>

Would a personal name be preferred for the Developer's Certificate of Orig=
in?
https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/tree/Do=
cumentation/process/submitting-patches.rst?h=3Dv7.4#n438


> ---
>  sound/hda/codecs/realtek/alc269.c | 11 +++++++++++
=E2=80=A6


Regards,
Markus
