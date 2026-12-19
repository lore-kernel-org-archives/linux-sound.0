Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797703561;
	b=fC7aZtgANFKHBMODG/G93OaDaGzHa3E2KUm1gtLBrNrr26LxSMASlrm7r7JS/MISDCEE
	 Jcffqgp4i9gXnUnzPCAnKFZF2diXzUSd1VIf+cuRtdSkncFbIFO8aHGjGF8y28Mjy8Kgg
	 JLXKxKUVK8+YPvbbPHhlVtVBocqLImWcQ8gnSpTxa2IBtFdqCKgt+nkwIpoqLaptybxKI
	 P94a0c/uYajxhxjL3xXu/asO1ADGJZcX+UlMf6xftYPC5yeTM9I0w84VH7k+CT/k8JTNq
	 NDrhu0Pp9U7KOLumfnhIpVtNZzwTLlMZUoF7mz04lyiZBAuRpOoo4hU6qlDbDzfIIGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797703561;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Provags-ID:X-Spam-Flag:UI-OutboundReport:Content-Transfer-Encoding;
	bh=UqsnGDAX+N0J7WDCFYZKDYZGF9Gy53sI5tBBp3/ZG2U=;
	b=djGUnKwv0M1tu7KJk1WpCFREc0ly+PM9btteWsnw0wtfCh+N9qsabnbTWRRbxHWn1GpB
	 xmOAUcPO9lWHVqUAso3hWQ0BsGTo8fG8anrvQqEH0kYwMO5j4LDfqspQIDEic523ihlKK
	 Hyz2c3jWwnBdFBm0UOn7lAe6iaPOhrZsz73sK9BfF3A2UNp/qHALrx9cl9q1YYAJZLgu2
	 1juHpF0uM+44uqFgQI7yLubBwj0uG0KJBZ3U/QpepG5HblRqyQv2Ad/rfIpRY9/Vj109R
	 1JlIwK6FXGvwXsEuCsIOJCW2yyqi2EYsm2cRXzXinG/7M3w4/H/xAgGqD3FmGlGpljA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.li;
	spf=pass smtp.mailfrom=gmx.li;
	dkim=pass header.d=gmx.li header.i=arc@gmx.li header.a=rsa-sha256 header.s=s31663417 header.b=YrmbuwZt;
	arc=none smtp.remote-ip=212.227.17.20
Received: from mout.gmx.net (mout.gmx.net [212.227.17.20])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0DF1606A682
	for <linux-sound@vger.kernel.org>; Sat, 19 Dec 2026 18:06:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0DF1606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.li
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.li
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.li header.i=arc@gmx.li header.a=rsa-sha256 header.s=s31663417 header.b=YrmbuwZt
DKIM2-Signature:  i=1; m=1; t=1797703559;
 mf=PGFyY0BnbXgubGk+;
 rt=PGxpbnV4LXNvdW5kQHZnZXIua2VybmVsLm9yZz4=;
 d=gmx.li;
 s=s31663417:rsa-sha256:e92xUYbIXksHkKSYPI5V86XTP7JO
   pGwo/hr6sLQ857WUaBwuylqPv17AGfzaaG5Xdh1gbp28Lurz88ml49sA/k7cfdl3py/Cg0F4zcg
   rxblW036rxtpU9QwPUKZb5BvI2MlMAzLQn7Kd5/7AUUNH/Doe8rIZO2pNmZfUNlX6QXZIYJgGnx
   MjQcrZ4N1Mp0l11sRawvKbY5rNHcGyPZ/475HvJbl2z5cfZL/jUVhfneJo4e0WbT/fF7JnKvS7v
   lubUCSXzGcShG3wXwJ4L+j4eQndiZCffqJ9QjOVA7TnsNZy+57CgEhJ4Yqk6eGiGoXC8JaCK3FS
   LwZiBH8W56o3Nw==;
Message-Instance:  m=1;
 h=sha256:
   PKdDtu2sYfkMr99MiROL0SXy/9LSZ7mfT50kyB9vIB4=:
   UvethY7H2+6UmohYLTh0BfS7+LMxmJqHF1yImvgtBcM=,
  sha512:
   sUYLJO77Cf9qU+2sLCuif/YsXppbyVjqoL/Lf/HsCKrHDb0brjpudcOB+kAQseZ6K+c4Vo90UWtFRnsm5XkJhA==:
   na4zqyP7axzX6hHecM6n9upiyhcTQ4/YXLCkDcYQA9+zTTrDKu7pa8Qve3YXiYYbQ5FX5d8iCq6iNVwzf4iaWA==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.li;
	s=s31663417; t=1797703538; x=1798308338; i=arc@gmx.li;
	bh=UqsnGDAX+N0J7WDCFYZKDYZGF9Gy53sI5tBBp3/ZG2U=;
	h=X-UI-Sender-Class:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:In-Reply-To:Content-Transfer-Encoding:
	 cc:content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=YrmbuwZtkulWCqnxTaLcdCppdsSw1aH664zAY0D/2Jz6C63I8Z6r3DkGp7dYI7ym
	 dpDho7gk7iagCFTsPVAfHUHYWAD7AQN8su7usdjwhNIkMquoyzJdQnC9wcXludWgA
	 YDGuhLhQ6q3lYyKWuUjq+Ypo8+jXvHPDbM7gUVgz1mFtcs432F+4PBxj42lCkZFTP
	 NGPTcqPZTulwXsON61+pSRKktYt/mweUxDbNjCMOJogD80+fK/4AXkds9ypUk1Q+a
	 cEqv+ugUI0tYE0hHjqSq51E0yohdRbKH/XbAgVOS1ff2Lgt+/AgizEgH+2p1TdZwI
	 KJVOX90xXLc9bQUZZg==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx105
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1MmUHp-1y5Y7U2GtV-00laIV; Sat, 19
 Dec 2026 19:05:37 +0100
Date: Sat, 19 Dec 2026 19:05:36 +0100
From: Christian Ruppert <arc@gmx.li>
To: Will Porter <mrwillporter@gmail.com>
Cc: Takashi Iwai <tiwai@suse.com>, Jaroslav Kysela <perex@perex.cz>,
	linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org,
	Neil Andrews <neil@androos.io>, Nikita Tarasov <nik@tarasov.top>,
	Etienne Robert <etiennerobert33@gmail.com>
Subject: Re: [PATCH v5 22/22] ALSA: mixer_audient: Restore cached controls on
 resume
Message-ID: <aybHcOFFcah1jaot@khmer.arcnet>
References: <sashiko-outbox-273235@kernel.org>
 <20261216221853.943461-1-mrwillporter@gmail.com>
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
In-Reply-To: <20261216221853.943461-1-mrwillporter@gmail.com>
X-Provags-ID: V03:K1:LV1T+0zgAHxaI8LRuq1LJkcJkpeBC7rUOYU22KhfK3xGPa7+ceY
 hEpbZunI30J/nLtn3Lr3ctd7kyxFgkUFKS3zgNgUhbXTPh+gqAB9bG6G0otqsu4KnxONqgj
 HPXteVyAltmh9fQOdYW3zX0f80cc6JAhCLJ+QvKIoiMpFAkEox5BBuXJjUejU/cVsGmKzEd
 OvYjDDzNWNCjfDuNLwXHQ==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:zssDVnurw0w=;l5YzHEkiR7qKDXop0ou7nBTgE8i
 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
Content-Transfer-Encoding: quoted-printable

Hi Will,

On Wed, Dec 16, 2026 at 04:18:53PM -0600, Will Porter wrote:
> Hi,
>=20
> sashiko-bot found that the resume callback can send a value that was
> never in the cache. I think the finding is right, and the patch below
> fixes it on top of v5.

If my understanding of this one is correct, it seems to be yet another
symptom of the broken locking and should be fixed as a side-effect of the
resume locking fix.

Also, your proposed patch below might make the fix of the cache
invalidation race condition upon update events impossible. I think we
should keep both independent: Suspends during which the device loses power
are most probably extremely rare compared to update events (at least for
devices which send them).

Do you think it would make sense if instead we simply initialize the cache
with safe values until we fix the underlying locking issues (to prevent
hearing loss and heart attacks of those who plug this into high power
sound systems)?

> Takashi, would you prefer this folded into patch 22 as a v6, or
> applied on top of v5?

Depending on what it is it's probably best to keep it separate in case we
want to roll it back after locking is fixed.

> Christian, can the EVO4 runtime-suspend on a normal desktop, or does
> another interface keep it awake? On the iD14 MkI, usbhid keeps it
> awake, so this path needs a test setup there. If you have time on the
> weekend, a run with this patch on top of v5 would help too.

The EVO4 can runtime-suspend but I have yet to find a way to make it lose
state or power during the suspend without re-enumerating. I tried several
approaches suspending the entire system but my host system doesn't seem to
have a power state which provokes this. So until I figure something out
this is untestable on my setup.

Best,
  Christian
