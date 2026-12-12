Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797071018;
	b=qbAdMpqfseSZ1G5gEhFqBo7h1q7qGxgQXPntPhpOpGl8lnB1cbnEvL3RnfeEtPoPjZjh
	 lWQDhpE8z8oxCLDeFVGu6E/a2Su4v0A7e2JZmI+51mBa8DGegHwgOz30dINWdFuEe2CnR
	 5/SvEp85j+2nZ9heR1/JptdTS/T6w1XFD13k90LLnT4Y3d7rDVE2iVEu7wtoa55Ubu0uo
	 RqmaH5c8FF8QbtfCbSj6LMie4V/c/mUFyUwv7pNedPy5IqJjkJVgG19QeYAqPnLv2lX6b
	 VnUNBv0aI0l9NCrCxoRHHF4NhuEN7Iwn2frHsQDww3fLFvle0czOexvXdfinqeZlrwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797071018;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=NBmsGYPzkqhPPCuWrbTHThSU2+Imf7XVPdTFlb+DwcE=;
	b=1AzzaFI7jp28KR/PLQS2DEzzORAJbLFg3QRdrRe710htv70iAuz8HQhn/6+U2dtOMfSj
	 6QyTStTljSZ3ulB72AIXo2hx7Fz+d4VCI2Ssau32D8Z55hTzk+bdfjCDRZh6iMf1ZDkdJ
	 tGpS03N7VwIpqUsbePeF8cfNSJDEsPZ625fHeq+oSwXyHDEe+aaH7/zHWwfmrSsuNB/QJ
	 +ZrQp573X1V7VLAwDxVIC4gmBo2odNiJNZD52qXKRtqhUphYNw1FCPoh3gRuOPeG8HuBq
	 ymSPqG6XQ/Q+FFS3LiU2H2JSbqVXQu7jO+ydDNe6GYVfF5wvxMxvexhkWA/NVrpk5ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=QDFPvFGZ;
	arc=none smtp.remote-ip=91.218.175.10
Received: from mta0.migadu.com (out-10.mta0.migadu.com [91.218.175.10])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D3F6606A327
	for <linux-sound@vger.kernel.org>; Sat, 12 Dec 2026 10:23:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D3F6606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=QDFPvFGZ
X-Envelope-To: linux-sound@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=k/1quoMd6wzEJs8JLqYRpzEiG4HS43GYjNwzs9ECBDM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797071015; v=1; x=1797675815;
 b=QDFPvFGZN0KvAyOoBmgAXO3S/NBhmlj+Az9qOXSg0aVPq3X6+xLkIk2Llx8gOmOCgArMIoj6
 3HzllInZxV6wYppjRc/OafT3xmuvlKD/al3T7bmFbWf7aXZcHqQkqkIvHL7x5i0eM1dBm0X354x
 ZpeqxfVYjwJTIRI1pNK6EuZU=
X-Envelope-To: linux-sound@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id e649197db1eea630;
	Sat, 12 Dec 2026 10:23:35 +0000
X-Mizu-Trace-ID: e649197db1eea630
X-Migadu-Flow: FLOW_OUT
Message-ID: <cf85d827-a736-4020-a987-c09289ab8bc5@linux.dev>
Date: Sat, 12 Dec 2026 11:09:24 +0100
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
Subject: Re: [PATCH] soundwire: dmi-quirks: add ADR remap for Surface Laptop 7
 (Intel, SKU 2108)
To: Otto Corley <otto.corleyiv@gmail.com>, vkoul@kernel.org,
 yung-chuan.liao@linux.intel.com
Cc: linux-sound@vger.kernel.org
References: <CAMfySaFu-fppGfQL8P47P=Xo5MQaXXREkzQUa5J2CbOu5oTvjA@mail.gmail.com>
Content-Language: en-US
From: Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>
In-Reply-To: <CAMfySaFu-fppGfQL8P47P=Xo5MQaXXREkzQUa5J2CbOu5oTvjA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/12/26 00:30, Otto Corley wrote:
> The Microsoft Surface Laptop 7th Edition with Intel (SKU
> Surface_Laptop_7th_Edition_With_Intel_For_Business_2108) describes its
> single physical RT1320 amplifier twice on link 0, as two _ADR entries
> differing only in SDCA class id and sharing the same unique id. Only
> the class 1 entry enumerates; the class 0 entry is a ghost whose
> SmartMic endpoint collides with the real one, so sof_sdw fails to
> probe with a duplicate SDW0-Capture-SmartMic stream (-EEXIST) and no
> sound card registers.
> 
> Mirror the existing Surface Pro 11 (Intel) remap (commit
> d32e04c05234) for the SKU of this model: remap the ghost _ADR
> 0x000030025d132000 to 0.
> 
> Tested on a Surface Laptop for Business 7th Edition with Intel
> (SKU 2108) with a 7.3-based kernel: the ghost device no longer
> enumerates, the sof-soundwire card registers, and Speaker,
> Headphones, HDMI and Mic all work.
> 
> Signed-off-by: Otto Corley <otto.corleyiv@gmail.com>

Reviewed-by: Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>


