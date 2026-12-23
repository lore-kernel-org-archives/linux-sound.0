Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.61
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798015823;
	b=TwLFxsydirdy6zWlqIZw9o5G7jwzn8wI3dRYDt+2st5psmLZ35xaobTNKCzNPbyDeJmT
	 lxncpzzAjIOeUvahUlxKNaZvv7S9rR/V3Pi2p0vqf6vekf79dkh+IvB45J798EJKFSAe3
	 MaMwTlNzAaW1XoWwKl0z6fwOnaz2Ok5bC102pWczVQD01lElDfEAb9OxROBArj/H5zu/T
	 WoZpyKlwLGWMxN4Sb0xtPZeZF1nu4vDAMSFRul37BsnhTCYfmKQrRCMAoMRQh9rIx0jNd
	 mAl9AG2z++zSjrYHhxpuMAGJNmgtubRDT3X4AQ+M1qprE+vg7zObEMKegDxvNwKUWdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798015823;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:Content-Language:From:Content-Type:
	 Content-Transfer-Encoding;
	bh=Zw4734cVXIJ6BnJkWBvunhN3BkuPV3AuWDYVyDxH+Tw=;
	b=URUC/c/lh7KbbNXKA/LSCdehKbtd2Tcow5Y8gw9Xqdx7NJQVKUV4IpVPC4Ac8SKBff8A
	 R0Tk7AY4Ik+kM7uF2nXNSKwQjo5MxG7cPfylVtjR5V/bskMqFVT5QIFOIhJJlcvR+d0gB
	 3rn/gGhZpi6BTcSwlOYBwSwXBwN6HMlOPZLC2PmUoFvu5lDI3FlNz9mAFp3udKsyX+Zmn
	 EnH0x/qQULyxzQVFDhr71TcysDxcEMz/6YB8EvkCr5HsmD4WeqD8OIf6TPRRbPmvAcyGt
	 ReFl9cBaOoIhXA8uA7f8ZkgAyZG7wsJAV+qJ14EFsxahmNtDuDg3/a+1jjR1RWO6UPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=WBX5TNJy;
	arc=none smtp.remote-ip=95.215.58.61
Received: from mta1.migadu.com (out-61.mta1.migadu.com [95.215.58.61])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BCF0606A337
	for <linux-sound@vger.kernel.org>; Wed, 23 Dec 2026 08:50:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BCF0606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=WBX5TNJy
X-Envelope-To: linux-sound@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=5u4Fhf5Gb06c/Cw94dOCR2k0YKQznNgn1VXAMoCgZjY=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798015815; v=1; x=1798620615;
 b=WBX5TNJyf1pAlIyBxf8U2RVxC+K94pBab/mczc09oLPnuuG1620fz+6YXt8f/ozgn6N+ujZJ
 YW5m2FMEJRdEYUNpRhrk+OaSHD7EnDxdG8Jh7wzxzXq+/6B2QXJaf4QmKFdDjasd2dzHKcez+XS
 5xJpXL3xINiognb6W7TacP2k=
X-Envelope-To: linux-sound@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id e7a6cc35266526a3;
	Wed, 23 Dec 2026 08:50:13 +0000
X-Mizu-Trace-ID: e7a6cc35266526a3
X-Migadu-Flow: FLOW_OUT
Message-ID: <69bd99f7-d72a-4020-a055-40463346a213@linux.dev>
Date: Wed, 23 Dec 2026 09:49:35 +0100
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


> Two ACPI devices create two platform drivers. The SoundWire
> manager driver then creates the machine device:
> 
>   ACPI
>    |
>    +-- NVDA9022 --> platform dev (AFE)
>    |                driver "mt8901-audio"                [ASoC 12/15]
>    |
>    |                probe:
>    |                  - map regs, register regmap "afe", request IRQ
>    |                  - register an ASoC component named after the
>    |                    device, providing:
>    |                      FE DAIs : DL0..DL5, DL_24CH, UL0..UL5,
>    |                                VUL_CM0..2
>    |                      DAPM    : memif/mixer widgets, I/O ports
>    |                                (I166.., O148..)
>    |
>    |      ^  SDW uses the regmap "afe" of the AFE
>    |      |  - returns -EPROBE_DEFER until the AFE is bound
>    |      |  - holds a device_link, so the AFE cannot go away
>    |      |    while SDW is bound
>    |      |
>    +-- NVDA9100 --> platform dev (SDW)
>                     driver "mtk-soundwire"              [SDW 11/12]
> 
>                     probe:
>                       1. look up the AFE by HID, share its regmap
>                       2. parse ACPI props, bring up the links
>                       3. register an ASoC component "mtk-soundwire",
>                          providing:
>                            DAIs : SDW<link>_Playback<n>,
>                                   SDW<link>_Capture<n>
>                            DAPM : PDI<x> widgets
>                       4. mtk_sdw_register_machine():
>                            a. match the peripherals found on the links
>                               against mtk_sdw_machines[]
>                            b. register platform device mach->drv_name
>                               ("mtk_sdw_mc"), passing the matched row as
>                               platform data
>                               (mach_params.platform = dev_name(AFE))
>                     |
>                     |
>                     |  registers platform device "mtk_sdw_mc"
>                     |
>                     v
>                     platform dev "mtk_sdw_mc"
>                     driver "mtk_sdw_mc"                 [ASoC 13/15]
>                     (matched by name, via platform_device_id)
> 
>                     probe:
>                       - get the mach from the platform data and build
>                         the card:
>                       FE links : cpu      = AFE DAI (DL0, UL0, ...)
>                                  platform = AFE (mach_params.platform)
>                                  codec    = dummy
>                       BE links : cpu      = SDW manager DAI
>                                             (SDW<link>_Playback<n>,
>                                              SDW<link>_Capture<n>)
>                                  codec    = SoundWire peripheral
>                                  platform = dummy
>                       routes   : AFE O-ports -> PDI<x>  (playback)
>                                  PDI<y> -> AFE I-ports  (capture)

Ah, this is very useful, please add this in the patch documentation for
reference. Thanks for taking the time to describe your view of the
subsystems.

> The machine driver has no ACPI node of its own. The SoundWire peripherals
> and the SSID are described under the SoundWire manager's ACPI node, so the
> machine selection table and the matching logic live in the manager driver.
> It is probed because the SoundWire manager registers its device, and only
> after the AFE is bound and a codec combination has matched. The card itself
> is registered once all of its components (AFE, SoundWire manager and the
> codecs) are present.

Don't you have an ACPI0018 HID that was defined to describe machine
connections? That's supposedly how Windows drivers build the moral
equivalent of the machine support - which endpoint is connected where.
Maybe this isn't used in Windows-on-ARM platforms?

>> I don't have any objections if you chose a different path supported by
>> the IP. What I find surprising though is that each PDI is mapped to "at
>> most one DP". What's the point of introducing a mux/demux control then?
>> Or did you mean "at least one"?
>>
> 
> No, I mean "at most one DP." Because PDI##_Config[4:0] represents the
> SoundWire data port number, which is used to program the PDI to SoundWire
> data port assignment, each PDI can only be assigned to one DP.

Then my question stands, if you connect each PDI to exactly one DP then
what's the role of the mux/demux functionality?

>>> Which AFE interconnect I/O port a PDI uses is SoC integration detail,
>>> so
>>> those routes (for example O150 -> PDI2, PDI7 -> I168) are in the
>>> machine
>>> driver.
>>> The I/O port widgets, the ‘Oxxx Iyyy Switch mixers’ and the FE-to-port
>>> routes are on the ASoC side, as in the existing MediaTek drivers.
>>
>> You lost me here. Is the Ixx-Oxx connection hard-coded (which is how I
>> interpret the 'SoC integration detail' wording) or configurable by
>> users? In the latter case, would there be a default?
>>
> Sorry for the confusion. 
> Oxxx can connect to any Iyyy, but we only list the routes('Oxxx Iyyy
> Switch') we intend to support. If you see 'Oxxx Iyyy Switch'and 'Oxxx Izzz
> Switch' controls, it means that Oxxx can connect to either Iyyy, Izzz or
> both, and users can decide the complete route via the Switch.

> The PDI and I/O port connections(decided by hw design) may vary across
> different chips (for example, O150 -> PDI2 in mt8901, whereas O152 -> PDI2
> in other chips; however, we currently support only this chip).
> Consequently, the mapping has been placed in the machine driver. This setup
> is acceptable even though the PDI is connected to the fixed port.

Humm, this is a bit odd to put SOC-specific constraints in the machine
driver, no?

And actually how would you identify and handle different chips since you
rely on fixed HIDs?

>> I remember in the Baytrail timeframe we relied on such switches and
>> always had 'no route' error messages when users didn't provide settings
>> for ALSA controls.
>>
>>> The machine driver builds the BE links, and their codec mapping uses
>>> the
>>> common soc_sdw_utils helpers, as Intel sof_sdw does.
>>
>> ok
>>
>>> User space selects the route by setting the ‘Oxxx Iyyy Switch’ controls
>>> and
>>> the PDI demux/mux select. When an FE opens, DPCM walks the DAPM graph
>>> from
>>> the FE DAI and connects the BE DAI that the enabled routes reach.
>>
>> I think that statement answers to my question on the Oxxx Ixxx switches,
>> but still not clear on PDI mux/demux.
>>
> 
> The PDI mux/demux is used to meet the Cadence IP design requirements. I
> also noticed that the definition CDNS_PDI_CONFIG_PORT exists in
> cadence_master.c, but no usage of it is found in the driver. This is
> another difference between the two drivers.

I no longer have access to that documentation and don't remember this
register, so can't comment on this one.
The reason why Intel didn't do any configuration is because there's
nothing to configure, whatever the PDI receives is copied verbatim by
the port. I still don't quite get why you'd need a mux-demux in a 1:1
connection setup?


