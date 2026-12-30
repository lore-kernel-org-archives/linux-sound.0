Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.122
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798651969;
	b=Ur6+tzdIhzVjQHWaN7LBGMj2MAYCj4xsOA5IzSsKmMUdTKWfTY9Utq4F9NS4Mr2YVB8r
	 5AGzSVugOrnSITwALu/fYBJeb3dPg03rlN/xKRsynwnUFCenoknjVH7H3PT3PmJLPTd79
	 egttlPxXi437DYP3vRF6Xn+jIjNCDMAvvnNmQUo3R0AEFzN7lpar7nDr0pc3Or1+2TNOz
	 +6XsSWmzRWoTyGP9dx61cjT93XEhRu6qVuptfiYL0Rfbnak/BMvdvDsakgMcY6r2vwFlW
	 lCImMdzBtTW+/uXsyYdKDePHjvZIFYf1LgsPSk2KHRtmxt1tJilI4IzIVWhbvk3LjCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798651969;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:Content-Language:From:Content-Type:
	 Content-Transfer-Encoding;
	bh=K1Sd24dyhIEE3acOPGydw1hSJg9RxOgNpPb3SfoCbz0=;
	b=WuEBzj/waFAk7pL7mw1W9g2qlMQxStKOytAZakiqRJiVfY+chttWurkLO8YRz61eglNK
	 o/CSgCf9fZ3TWkMnxvOwWgChzvu2X8GRUNmPruxsMUThFv8dRiYg5bthvWWkGVPVE/7y0
	 w0bqktlGbSlWCkuk8FhESUeTqOXV/NtrX8oadZ+1E2R6BT7Ua42WgvVi6PTT5EPrElPvR
	 mAtx3leXLNJYL7VyFUeg4FT1ctVJuOITqk0J1QyCYlzFd9AOMjuVjYP0cCin71Yjxqkhu
	 4f5JfCKdHtk4M5PrJCD2wgU7N+bFLMsoWAmUyPZuD86c3PIRWDJ3TeWwhlsMkRT9jZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=X9VeaoBp;
	arc=none smtp.remote-ip=91.218.175.122
Received: from out-122.mta0.migadu.com (out-122.mta0.migadu.com [91.218.175.122])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2472B606A31F
	for <linux-sound@vger.kernel.org>; Wed, 30 Dec 2026 17:32:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2472B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=X9VeaoBp
X-Envelope-To: linux-sound@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=K1Sd24dyhIEE3acOPGydw1hSJg9RxOgNpPb3SfoCbz0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798651966; v=1; x=1799256766;
 b=X9VeaoBpKCxYU+cX8Vy+LAGhzVSWX8whjtmfRQk/3TxvmMW1S21MXvsaPSQ79iygI1pJq/NW
 hXH+7Cbbqanz6cyeR5utE6Ewy+EOwmVZmMkVbaSffwXjqNElhvy+rDSL1h96dlAk3aV0bYkoEBN
 9f8wKvYG6wQd/yQQCw29r63o=
X-Envelope-To: linux-sound@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id eddbbf94219636cc;
	Wed, 30 Dec 2026 17:32:45 +0000
X-Mizu-Trace-ID: eddbbf94219636cc
X-Migadu-Flow: FLOW_OUT
Message-ID: <0a0cbf7e-c0d3-419b-b01d-b36a6d456274@linux.dev>
Date: Wed, 30 Dec 2026 18:29:13 +0100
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


>>> Each playback PDI (PDI2-PDI6) has a demux that can connect it to any of
>>> DP2-DP6, and each capture PDI (PDI7-PDI15) has a mux that selects which
>>> of DP7-DP15 feeds it. The "PDIn Demux Select" / "PDIn Mux Select"
>>> control
>>> chooses the active DP, so a PDI is connected to at most one DP at a
>>> time.
>>>
>>>  Playback:
>>>
>>>               +- "DP2" -> DP2
>>>               +- "DP3" -> DP3
>>>  PDI2 -> PDI2 +- "DP4" -> DP4
>>>         Demux +- "DP5" -> DP5
>>>               +- "DP6" -> DP6

[1]

>>>  "PDI2 Demux Select" = None/DP2..DP6
>>>
>>>  Capture:
>>>
>>>  DP7  - "DP7"  -+
>>>  DP8  - "DP8"  -+
>>>   ...           +-> PDI7 Mux -> PDI7
>>>  DP15 - "DP15" -+
>>>
>>>  "PDI7 Mux Select" = None/DP7..DP15
>>>
>>>
>>> A PDI can connect to only one DP, but it can actually connect to any DP
>>> (though this limitation may be removed in V2, where playback could only
>>> connect to DP2~DP6 and capture could only connect to DP7~DP15).
>>
>> Ah ok, I think we were talking past each other.
>>
>> In the original Cadence design, the PDI had scatter/gather capabilities,
>> where the data could be send to multiple data ports or received from
>> multiple data ports. In this design, the 'Mux' is really only a 1:1
>> route selector.
>>
>> We had a similar flexibility in the Intel design, but we ended-up
>> routing PDIn to DPn. There was no point in managing a more flexible
>> routing since the SoC-side data ports could be programmed at will
>> (Hstart, Hstop, offset, etc).
>>
>> Unless you have a strong reason to keep a flexible DPIn-DPm routing I
>> would suggesting simplifying it to 1:1 - or fixed assignments for
>> playback and capture as required.
>>
>>
> Yes, we need the routing because of a limitation in the IP integration. In
> the original Cadence design a PDI can carry up to 8 channels, but on MT8901
> each PDI is connected to only one pair of I/O ports (Ixxx/Oxxx), so it
> carries only 2 channels. Multi-channel streams are therefore built from
> several PDIs. One DP takes a different number of PDIs depending on the
> channel count and use case (for example, 2 channels use PDI2, and 8
> channels use PDI2–PDI5 on the same DP), so a fixed PDI-to-DP assignment
> doesn't work. The demux/mux select lets us attach the required PDIs to the
> DP.

ok, then your diagram [1] above is rather misleading, you should
represent the connections differently to show how multiple PDIs feed
data into to the same data port.
Note that the SoundWire spec does not require multichannel data to be
sent through the same data port. You could virtually stitch data by
playing with the DPn registers, specifically the offset register, to
make the stream appear as multichannel.

