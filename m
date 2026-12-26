Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798281346;
	b=H0YImRnJm13/+ljaJjs1EuES+5JCrf8NoDkdITUYR5Qqk30c6b/nxf6kgEMaAAkgaZv/
	 NiZOxkK6xG5yaoGm6tP2qVq0jZYOcAH9cGjw5OzHN+kUjWyzlcRx0rUG7j83rqmW5Btxe
	 Actr20T1GQcA1X7Y0qlgSNDvhB/DO0etuke+BlnIKXnduk/fTia7yTWmT6CpGrezojIY2
	 WNtBYzB51yh9VZOm8DJXc5D7bhU805NAHvySac0+Qi5QbZJjsoT6I2fIVWY7xs2RVOGXP
	 FvDqQJU0j1tL1zY2QFr/xvoEnVMnseaQBAF8Z7aDwzUeTZbw42p29Y9rd+X7VC35wIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798281346;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 From:Subject:To:Cc:Content-Language:Content-Type:
	 Content-Transfer-Encoding;
	bh=bRcvYQZH40UEF3+EfgPfbaBU4KE0yhW8lyEqTSR7duE=;
	b=e5uPK940dDEcMwIihRxNTkDj384j9F/tV5iRp50Yu6nJijEWVZsgUAwVB8WiXFFnJhEl
	 lZzAbKpnfiWKycQZE5G9d3oODd2+H/cSzuOhUOH3YDb89MQ17RkdBeKMJISyudjyrer10
	 MPZrW27VhSVXAR8xpOsSqOYFQ24TavpLSNolYmn8/0fHmOLGuPilwHbaeHWC2vVzMk7/L
	 n7NhlW7i4cTbyCDKkQ5/8GdTZ6zvi4O8pKXOyVhfvuuBUz/pnI40zRK6vHYdEwXaGFpM6
	 x6HWY46FF+9K2IKdNNzd22dNiVeycg0iIFXBlZtzAHQ8/2KVTH6PbhYn9iy3V/788Aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="gPup4/d0";
	arc=none smtp.remote-ip=95.215.58.43
Received: from out-43.mta1.migadu.com (out-43.mta1.migadu.com [95.215.58.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E44F606A31F
	for <linux-sound@vger.kernel.org>; Sat, 26 Dec 2026 10:35:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E44F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=gPup4/d0
X-Envelope-To: linux-sound@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=yuUR2g411jbm8hJl4KZr81dQ8SJ5zoZ0FERO+0S0qMg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798281343; v=1; x=1798886143;
 b=gPup4/d02MTH2yoDQBKgmA67eWB75cuMSEwzx1o0ftsnR/L1XstJnMmKO9t7l5rG1QPg/OGX
 QcSkPoY5nIObw0YYLUdrn37d74hCtjCAc/ov7+YiLyzWOgXDL/l/8LPVn29Pe+dUImljuqN9vcA
 gR+LHw0bvS0QIxUijWyPaSs8=
X-Envelope-To: linux-sound@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id d3d8f6552c4cbc59;
	Sat, 26 Dec 2026 10:35:43 +0000
X-Mizu-Trace-ID: d3d8f6552c4cbc59
X-Migadu-Flow: FLOW_OUT
Message-ID: <6bc2c9eb-4b34-4b3f-bc24-c260cdd05ff3@linux.dev>
Date: Sat, 26 Dec 2026 11:35:30 +0100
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
From: Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit


>> Don't you have an ACPI0018 HID that was defined to describe machine
>> connections? That's supposedly how Windows drivers build the moral
>> equivalent of the machine support - which endpoint is connected where.
>> Maybe this isn't used in Windows-on-ARM platforms?
>>
> 
> Windows on ARM also uses the ACPI0018 HID. We never take it into
> consideration because it is not a private HID, and no precedent has used
> this HID. Do you suggest that we use this ID to register the machine
> driver?

Well if your machine driver models chip-specific connections between AFE
and SoundWire manager that wouldn't work indeed. The ACPI0018 was
intended to model external connections for different endpoints, not
internal routing. So I guess your existing choice of registering a new
device is the only solution. You should just document this design choice
for the record.

> The Oxxx/Ixxx widgets and the 'Oxxx Iyyy Switch' are defined in the AFE
> driver under sound/soc/mediatek, while the PDIx widgets are defined by the
> SoundWire manager. Only the machine driver can see both, so the routes
> linking them (for example O150 -> PDI2, PDI7 -> I168) are added there as
> card routes. The I/O port widgets, the mixers and the FE-to-port routes
> stay on the ASoC side, as in the existing MediaTek drivers.
> 
> Do you have any better suggestions?

I don't. Traditionally the machine driver is a way to connect SoC and
codec, not two parts of the SoC handled by different drivers, but that's
not "illegal" either.

>> And actually how would you identify and handle different chips since you
>> rely on fixed HIDs?
>>
> 
> Currently, hw_ver is configured in both soundwire and AFE ACPI to identify
> different chips. Additionally, different machine drivers exist for
> different chips in the existing MediaTek driver. However, the driver
> implementation for follow-up chips is still under discussion, and the plan
> has not been finalized.
> 
> Have you observed a potential problem in the current design?

No, if you use some sort of hardware identifier in addition to the HIDs
you're good.

> Each playback PDI (PDI2-PDI6) has a demux that can connect it to any of
> DP2-DP6, and each capture PDI (PDI7-PDI15) has a mux that selects which
> of DP7-DP15 feeds it. The "PDIn Demux Select" / "PDIn Mux Select" control
> chooses the active DP, so a PDI is connected to at most one DP at a time.
> 
>  Playback:
> 
>               +- "DP2" -> DP2
>               +- "DP3" -> DP3
>  PDI2 -> PDI2 +- "DP4" -> DP4
>         Demux +- "DP5" -> DP5
>               +- "DP6" -> DP6
> 
>  "PDI2 Demux Select" = None/DP2..DP6
> 
>  Capture:
> 
>  DP7  - "DP7"  -+
>  DP8  - "DP8"  -+
>   ...           +-> PDI7 Mux -> PDI7
>  DP15 - "DP15" -+
> 
>  "PDI7 Mux Select" = None/DP7..DP15
> 
> 
> A PDI can connect to only one DP, but it can actually connect to any DP
> (though this limitation may be removed in V2, where playback could only
> connect to DP2~DP6 and capture could only connect to DP7~DP15).

Ah ok, I think we were talking past each other.

In the original Cadence design, the PDI had scatter/gather capabilities,
where the data could be send to multiple data ports or received from
multiple data ports. In this design, the 'Mux' is really only a 1:1
route selector.

We had a similar flexibility in the Intel design, but we ended-up
routing PDIn to DPn. There was no point in managing a more flexible
routing since the SoC-side data ports could be programmed at will
(Hstart, Hstop, offset, etc).

Unless you have a strong reason to keep a flexible DPIn-DPm routing I
would suggesting simplifying it to 1:1 - or fixed assignments for
playback and capture as required.


