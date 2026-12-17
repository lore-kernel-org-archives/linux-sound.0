Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.190
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797518761;
	b=Dfn7UnumgOpch0+UMxoOjecYLW451tCdm/dw/llrGV0Oj4BOcpiNBKqu8nN6f/L27aSZ
	 E95TEsMVBXwUDxoP0ArqSvTbf0sDOVzxasirmLaStPrBkLYZqEBNeVs/FKAYCrdxt9WJ+
	 K3GBrDQa0C6+AFWKfJ54IoicIEl0SIt1QjfFD8/Imy68WKvoqQPRBo28L/9tJNdPOkS4W
	 u7Va/qTNAbz0XZKbSeZeXh/MaIh1H/u2t5vRwqsyN0cXuAXbz4oG3l46KViyfkCFeXsWC
	 UmGuYTw/9zCXc4eAwoDKvEB3WxMeKPeB9Dtw7gEYP2KNi+WuOgSowRkLVHcNpENhJVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797518761;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:Content-Language:From:Content-Type:
	 Content-Transfer-Encoding;
	bh=ql/XT+ZQap0w1rBYHyeS5DSjtDL+nQCvP9ajx2Cl5r8=;
	b=j/N2japD69PY9QekK6AOIbkKzxTWvlUR5YFaEsLFkcr4+WaEF3FIYSTy6JyzuO10Bx3s
	 /TwSwVJleH7cfCBo22hJMCrQTibOaR9NOtl4vzuDIKDHYkHvwLMXaKtxt1sZ59GWPTQWE
	 3RSpXt+IrASNWq2Mf3sQ0ARti6MFbNbvPobSEuHSAQSOUUSdh+Ow004LNAXiVRjbjxWI8
	 +2KHCLDFjtuO6fUxkOeVo6v4p67ltlsIXE+FlA8/ej2IxsrwCeEmYFFeol75hZ1rn7QWM
	 3KJnmYJV3vQ/Lf8EZmaqaMOF7evVXRisJRhogp3mXQ5w7phD55V/ATfrFhU7osuYetQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=mxM+rnjU;
	arc=none smtp.remote-ip=95.215.58.190
Received: from mta1.migadu.com (out-190.mta1.migadu.com [95.215.58.190])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD683606A32E
	for <linux-sound@vger.kernel.org>; Thu, 17 Dec 2026 14:46:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD683606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=mxM+rnjU
X-Envelope-To: linux-sound@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=Jopp1TVwVHGj3+0ZsBRyxrAYzxn7Qme+LKrk+OoTkWQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797518758; v=1; x=1798123558;
 b=mxM+rnjUHm++pI6FZiTt5P+3Lm8VU6ipyroRzBHYQ2VkAZHl0g+PEy9icnlnLlctoCQLUFbb
 x8HpXjLSRpifnq7ZYQ/BiC2UqJOw7LAxoOhsUhqUZiY/rvKfQMqV/304Vyt3pztqrPeKJ1nvX9J
 NUusn51Nz+Mutzw0gRvUfC4Y=
X-Envelope-To: linux-sound@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id b3f28afe803ff963;
	Thu, 17 Dec 2026 14:45:58 +0000
X-Mizu-Trace-ID: b3f28afe803ff963
X-Migadu-Flow: FLOW_OUT
Message-ID: <3bc8f915-27ef-4cb9-99d5-cc2bc55bef8f@linux.dev>
Date: Thu, 17 Dec 2026 14:22:14 +0100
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
To: =?UTF-8?B?VHJldm9yIFd1ICjlkLPmlofoia8p?= <Trevor.Wu@mediatek.com>,
 Vinod Koul <vkoul@kernel.org>, Bard Liao <yung-chuan.liao@linux.intel.com>,
 Matthias Brugger <matthias.bgg@gmail.com>,
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
 "linux-sound@vger.kernel.org" <linux-sound@vger.kernel.org>,
 "linux-arm-kernel@lists.infradead.org"
 <linux-arm-kernel@lists.infradead.org>,
 "linux-mediatek@lists.infradead.org" <linux-mediatek@lists.infradead.org>,
 =?UTF-8?B?V2VpeWkgSHNpZWggKOisnee2reavhSk=?= <Weiyi.Hsieh@mediatek.com>,
 David Cemin <dcemin@nvidia.com>
Content-Language: en-US
From: Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> Thank you for your review. Please find my inline responses. This is our
> first time submitting the SoundWire manager driver, so any suggestions for
> structural revisions would be appreciated. 

Happy to help. I must be the only fossil left from the initial SoundWire
contribution :-)

>>> The manager is based on the Cadence SoundWire IP, and its master
>>> control
>>> port registers largely follow the Cadence layout. This driver still
>>> does
>>> not use cadence_master.c, because the control flow verified on this SoC
>>> differs from what that code provides to its existing users. The flow in
>>> cadence_master.c might work on this SoC as well, but checking every
>>> aspect
>>> of it here would take significant effort. Supporting the verified flow
>>> in
>>> cadence_master.c would need many new options in shared code that I
>>> cannot
>>> test with its other users. Keeping the IP control in a separate file
>>> avoids
>>> disrupting them, and also makes it easier to follow any future
>>> customization of the IP by MediaTek.
>> I must admit I find a number of directions controversial, specifically
>> this suggestion to fork and re-implement the Cadence IP support.
>>
>> It's possible that it's the right decision in the end, but you'll have
>> to explain why with technical details. It wouldn't hurt e.g. to describe
>> what parts of the IP are used differently. IIRC the Cadence IP has been
>> around since 2015 and it's rather small. I find it surprising that you'd
>> find ways to use it in completely incompatible ways requiring
>> duplication of everything.
>>
>> One difference that I see in patch 2 is the use of polling for commands
>> v. an interrupt. That's a valid use of the IP, but I don't see this as a
>> good-enough reason to introduce a different module that uses the same
>> register layout, the same MIPI DisCo properties, the same concept of
>> ports and PDIs.
>>
> 
> Initially, we did not process commands using FIFO and only verified the
> polling flow. We also enabled the wakeup interrupt, which was masked and
> blocked wake in cadence_master.c. These are the primary differences I
> identified at the beginning.
> 
> Notably, we had never verified the interrupt flow before. As I mentioned in
> the cover letter, the flow in cadence_master.c is potentially acceptable
> for us, but it requires more time to evaluate its feasibility.
> Consequently, I decided to take a shortcut for bring-up and create another
> file for MediaTek's usage.

I believe it'd be in everyone's interest to identify differences and
make the behavior configurable. You could e.g. have a flag passed to the
Cadence IP that specifically enables wake interrupts, message
interrupts, etc.

> As you mentioned, there will be two modules that utilize the same register
> layout. If you strongly disagree with the partition, we can evaluate
> whether to adopt the existing cadence_master flow instead or determine if
> we can fork the existing function to ensure that we can replace the same
> register control in the MediaTek driver with APIs defined in
> cadence_master.c. After completing either action, there will be no cadence
> layout shown in the MediaTek driver.

I think at the very least we should keep the register definitions common
in the header file. That's the minimum bar for me. Then a set of helpers
such as read/write, etc.

>> At the same time, the calculation of block offsets and bandwidth
>> allocation isn't dependent on the Cadence IP, that should be indeed part
>> of a Mediatek-only module - just like Intel did.
>>
> 
> Currently, there is no significant difference in introducing the necessity
> of implementing the MediaTek private allocation method. We are using
> generic_bandwidth_allocation.c and a post-fix to meet our requirements.

ok, good to know.

>> An additional comment beyond the code partitioning/reuse open is "how is
>> this IP connected to the rest of the system"?
>>
>> - Patch 11 introduces a stand-alone _HID ACPI device, that's something
>> we haven't seen so far. I see this as raising interesting suspend-resume
>> problems if there's no parent-child relationship with the rest of the
>> audio subsystem. I didn't see any mention of suspend-resume btw, which
>> is probably 90% of the job for a controller driver...
>>
> 
> We are revising the suspend/resume flow to incorporate support for clock
> stop mode. Additionally, the power/clock control method is still under
> investigation. This is why you do not see the suspend/resume control in the
> series. The suspend/resume flow will be managed by the PM ops in the
> SoundWire controller driver.
> 
>> - In addition, it wouldn't hurt to describe how data will flow from the
>> audio subsystem to the PDIs and data ports. The Cadence IP was
>> deliberately designed to allow for all sorts of connections, be they
>> DMAs, FIFOs, you name it. I see a description of data ports as PGAs, a
>> demux to reach PDIs, but nothing about the host-facing connections.
>> Somehow there's got to be a DAPM graph continuity with some elements of
>> this IP tied to FEs, BEs and DAIs, no?
>>
> 
> The connections are established within the machine driver, with PDI
> connecting to the interconnection like other MediaTek I/O interfaces. I
> have included an ascii-art style diagram and additional details at the end
> of the email.
> 
>> And before you say "this is all addressed in the other patchset", I did
>> look at those additional 15 patches and found *another* ACPI NVDA9022
>> _HID, and yet another platform device for the machine driver. So 3
>> platform devices and still no power management?
>>
> 
> As I mentioned above, discussions regarding mtcmos and clock control flow
> are still ongoing. As a result, no power management features have been
> introduced in either series.
> 
>> Can I please ask that you show with ascii-art or simple text how the
>> various parts are connected? Also a tentative plan on if/when power
>> management would be introduced would help review. Thanks!
>>
> The power management reworking is expected to be completed within one
> month, making it ready in Q1 2027. Consequently, power management is
> scheduled to be sent after the base series is merged and the mtcmos/clock
> control flow is finalized; it will be sent in H1 2027.

I understand this is still a works-in-progress and I can't blame you for
sharing the power management details at a later time - we did exactly
the same thing back in the day for Intel.

What I was asking is more a description of how those platform devices
interact, when then are created/registered, etc. The main question I
have is how the machine driver is probed and which components are
provided by which platform driver. A simple ascii-art such as the one
below would be enough, not asking for a wikipedia entry.

> The following details how ASoC routes are constructed. I hope this
> information is helpful for your review.

it's very useful indeed, thanks for sharing the details. See additional
questions below.

> The simple DAPM graph for the existing MediaTek driver, excluding
> SoundWire, is constructed as follows.
> 
>  FE                                  BE            Codec
>         +-- Interconnect ---+
>         |                   |
> +---+   |  +---+     +---+  |   +-- ETDM --+   +-- Codec -+
> |DLy|----->|Ixx|---->|Oxx|----->|          |-->|          |
> +---+   |  +---+     +---+  |   |          |   |          |
>         |                   |   |          |   |          |
>         |                   |   |          |   |          |
> +---+   |  +---+     +---+  |   |          |   |          |
> |ULy|<-----|Oxx|<----|Ixx|<-----|          |<--|          |
> +---+   |  +---+     +---+  |   +----------+   +----------+
>         | Switch per pair   |
>         +-------------------+
> 
> 
> The DAPM graph that introduces SoundWire support is similar to the other
> existing drivers, as shown below.
> 
>  FE                                      BE                   Codec
>         +-- Interconnect ---+   +-- SoundWire mgr --+   +---SDW codecs---+
>         |                   |   |                   |   |                |
> +---+   |  +---+     +---+  |   |  +----+     +---+ |   |  +---+         |
> |DLx|----->|Ixx|---->|Oxx|-------->|PDIx|---->|DPx|------->|DPx|         |
> +---+   |  +---+     +---+  |   |  +----+     +---+ |   |  +---+         |
>         |                   |   |                   |   |                |
>         |                   |   |                   |   |                |
> +---+   |  +---+     +---+  |   |  +----+     +---+ |   |  +---+         |
> |ULx|<-----|Oxx|<----|Ixx|<--------|PDIy|<----|DPy|<-------|DPy|         |
> +---+   |  +---+     +---+  |   |  +----+     +---+ |   |  +---+         |
>         | Switch per pair   |   |                   |   | Amps/jacks/mics|
>         +-------------------+   +-------------------+   +----------------+
> 

That's very useful and should be kept in the patch documentation.

> The SoundWire manager's ASoC component models the PDI-to-DP routing. 
> For PDI2–PDI6 (playback) the route is PDIn -> PDIn Demux -> DPx. 
> For PDI7–PDI15 (capture) it is DPx -> PDIn Mux -> PDIn. 
> A PDI is connected to at most one DP. The component then adds DPx ->
> SDWn_PlaybackM and SDWn_CaptureM -> DPx for each DAI.
> BRA support is not included in this series, so the BRA PDIs have no DP
> routing. Only their AFE-side widgets and routes are present.

Ah this is useful and should be added to the patch documentation. In the
Intel implementation, the PDIs are just an interface for DMAs. The
mux/demux isn't used at all - I don't recall exactly why.

IIRC the PDI concept was introduced so that the same content could be
split on different ports, or conversely to merge data provided by
different microphones. In the end it didn't quite work when peripherals
were located on different links so we moved the mux/demux to a higher
level in the Intel DSP.

I don't have any objections if you chose a different path supported by
the IP. What I find surprising though is that each PDI is mapped to "at
most one DP". What's the point of introducing a mux/demux control then?
Or did you mean "at least one"?

> Which AFE interconnect I/O port a PDI uses is SoC integration detail, so
> those routes (for example O150 -> PDI2, PDI7 -> I168) are in the machine
> driver. 
> The I/O port widgets, the ‘Oxxx Iyyy Switch mixers’ and the FE-to-port
> routes are on the ASoC side, as in the existing MediaTek drivers.

You lost me here. Is the Ixx-Oxx connection hard-coded (which is how I
interpret the 'SoC integration detail' wording) or configurable by
users? In the latter case, would there be a default?

I remember in the Baytrail timeframe we relied on such switches and
always had 'no route' error messages when users didn't provide settings
for ALSA controls.

> The machine driver builds the BE links, and their codec mapping uses the
> common soc_sdw_utils helpers, as Intel sof_sdw does.

ok

> User space selects the route by setting the ‘Oxxx Iyyy Switch’ controls and
> the PDI demux/mux select. When an FE opens, DPCM walks the DAPM graph from
> the FE DAI and connects the BE DAI that the enabled routes reach.

I think that statement answers to my question on the Oxxx Ixxx switches,
but still not clear on PDI mux/demux.



