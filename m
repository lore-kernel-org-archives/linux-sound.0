Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.209
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797000250;
	b=cRm2OL7AG6rGcy+Ovm3KvG7mbhhiU9tKsPtnixsZoi8CdXM0a98TkdGzwzMlRNEzxX/w
	 KscK1nrQTK498/XnWS1gEXbSYpH5JvXn75fNUYO/LxDDo+JjMpS9MoPb4jLP2CzW4akpQ
	 ikqder85nMu/FU8mWTL6S11Z+BbGq+Pf1Yl2XWwxOxtC8tCD9dTVa2i4tGz+1eviIytis
	 16fdmWN2pOJXSUZjsYwBGpcJR42d0VWYmr/8Z5dOyqbV32ZZxTJLzUGMyp7Kh9alHeNVT
	 Z13CJxjp+yH4y79U7MrAxG1f7Sctd6XRpkzYh66bDSbbsJUFGiwvloVrmtyY2nmZFLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797000250;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=PlVCKYvep5oPbUvEYLRpmm8WDWoFCzPOSMjsb/Uxt48=;
	b=NqgCC5DinsU7j3y9BhCw5kDwPdG/Gb6ohu8NDBszr/aO7nu3b3407N9r28WS0iyhBZYd
	 hcuMHjGU5UOpehy7NzUEpLTD39Vy9JV6TT0XkVsi2W0e1MgSqnajPStSEVMZwJ5CacztG
	 v2dTtYsBoYhi91VPGsQdFviMWtFGTH4srcmpZ769WnFpyz53Md+6YKYkIQ1+TSVSQewbP
	 gptxPKDA395ZihZz0NygNKfdzQcbVIVk0mxDstVHHZLgK42Tn7rSnm1dpgS1pqSQskkVc
	 Wo5yj6UN9wXljSTHRIvz1YoPwSMrs0k7diFNzvhrKStNSk4Rf1/x6HwEnsm8zRHq40g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=aWvL2pXQ;
	arc=none smtp.remote-ip=95.215.58.209
Received: from mta1.migadu.com (out-209.mta1.migadu.com [95.215.58.209])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD62C606A325
	for <linux-sound@vger.kernel.org>; Fri, 11 Dec 2026 14:44:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD62C606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=aWvL2pXQ
X-Envelope-To: linux-sound@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=PlVCKYvep5oPbUvEYLRpmm8WDWoFCzPOSMjsb/Uxt48=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797000247; v=1; x=1797605047;
 b=aWvL2pXQFt+5wk4sD0lCEYjc0EOv1LYNVpoipFBGOnLK9uhY7iDEP1A78mEQpryuw/Qefe6+
 5rRPzplhUZWj4/7NmQ136r85j7SJFTHb2ir0R6kjZrqT3q0x+pubArncWX2/91XyNf+cqklFd9v
 xzEsoUvIo7AR+nn4PzEUktN0=
X-Envelope-To: linux-sound@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id aca2ade766ed9788;
	Fri, 11 Dec 2026 14:44:07 +0000
X-Mizu-Trace-ID: aca2ade766ed9788
X-Migadu-Flow: FLOW_OUT
Message-ID: <ddd2cd92-4952-4ae6-a095-3599e734ab6a@linux.dev>
Date: Fri, 11 Dec 2026 15:41:53 +0100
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
Subject: Re: [PATCH 00/12] soundwire: mediatek: add MediaTek SoundWire master
 driver
To: Trevor Wu <trevor.wu@mediatek.com>, Vinod Koul <vkoul@kernel.org>,
 Bard Liao <yung-chuan.liao@linux.intel.com>,
 Matthias Brugger <matthias.bgg@gmail.com>,
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: linux-kernel@vger.kernel.org, linux-sound@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org,
 Weiyi Hsieh <weiyi.hsieh@mediatek.com>, David Cemin <dcemin@nvidia.com>
References: <20261211092750.47819-1-trevor.wu@mediatek.com>
Content-Language: en-US
From: Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>
In-Reply-To: <20261211092750.47819-1-trevor.wu@mediatek.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Well, it's not every day that we have such a big/new patchset to review.

Thanks for sharing this.

> The manager is based on the Cadence SoundWire IP, and its master control
> port registers largely follow the Cadence layout. This driver still does
> not use cadence_master.c, because the control flow verified on this SoC
> differs from what that code provides to its existing users. The flow in
> cadence_master.c might work on this SoC as well, but checking every aspect
> of it here would take significant effort. Supporting the verified flow in
> cadence_master.c would need many new options in shared code that I cannot
> test with its other users. Keeping the IP control in a separate file avoids
> disrupting them, and also makes it easier to follow any future
> customization of the IP by MediaTek.
I must admit I find a number of directions controversial, specifically
this suggestion to fork and re-implement the Cadence IP support.

It's possible that it's the right decision in the end, but you'll have
to explain why with technical details. It wouldn't hurt e.g. to describe
what parts of the IP are used differently. IIRC the Cadence IP has been
around since 2015 and it's rather small. I find it surprising that you'd
find ways to use it in completely incompatible ways requiring
duplication of everything.

One difference that I see in patch 2 is the use of polling for commands
v. an interrupt. That's a valid use of the IP, but I don't see this as a
good-enough reason to introduce a different module that uses the same
register layout, the same MIPI DisCo properties, the same concept of
ports and PDIs.

At the same time, the calculation of block offsets and bandwidth
allocation isn't dependent on the Cadence IP, that should be indeed part
of a Mediatek-only module - just like Intel did.

An additional comment beyond the code partitioning/reuse open is "how is
this IP connected to the rest of the system"?

- Patch 11 introduces a stand-alone _HID ACPI device, that's something
we haven't seen so far. I see this as raising interesting suspend-resume
problems if there's no parent-child relationship with the rest of the
audio subsystem. I didn't see any mention of suspend-resume btw, which
is probably 90% of the job for a controller driver...

- In addition, it wouldn't hurt to describe how data will flow from the
audio subsystem to the PDIs and data ports. The Cadence IP was
deliberately designed to allow for all sorts of connections, be they
DMAs, FIFOs, you name it. I see a description of data ports as PGAs, a
demux to reach PDIs, but nothing about the host-facing connections.
Somehow there's got to be a DAPM graph continuity with some elements of
this IP tied to FEs, BEs and DAIs, no?

And before you say "this is all addressed in the other patchset", I did
look at those additional 15 patches and found *another* ACPI NVDA9022
_HID, and yet another platform device for the machine driver. So 3
platform devices and still no power management?

Can I please ask that you show with ascii-art or simple text how the
various parts are connected? Also a tentative plan on if/when power
management would be introduced would help review. Thanks!

