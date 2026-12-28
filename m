Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798452775;
	b=r2A1ZD1ceSjTEJxkU+tgqelzL9MIryg1VqEFHC7Ai5QAuLZNn9V7y/tLpKu4m6Rc/FNj
	 p/pn/4eNMZa3qnlkKOPzlK9wsBq5gRYYTkKbzY8/UcVxrd8Ud7ry+4uuefAK1SfrT2esa
	 g4l/a6Bx4pKkWOYq5O7qbJIBlIjU0/od6uaLiSDMY01DQ4cWqeXn5iTBPLoKraY2RrzDt
	 hCKdPOmcA+5zE9DlPfHLB+7DiKF91KENmBMvqNZNPYEaLuBhZTErCRjSHs2wVIYIervD5
	 IB+g2cyD4sfeEr8WiJbZSoEppzE4o8bkJeVlX+E5JpWDoeWE3y/ps+dTAWIkHOkT6tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798452775;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=mA2CzJb4Ptdbygzzn9jYBtDw8GP4UnvxJMvc7zj/pr4=;
	b=xets00iyU+Uwz9uBWa6SGsV+hqSwJNZw9vCuKHtcLhGeA0Ka7X8UCHM0lJCbw0RD/7Gt
	 eXOiP6OaOVS4J6icUc/N9WqS8GvXBP1Nx4epPx5WBQkUgGXKs4NHTiurtAgHUTJqj/hm4
	 NYV3FHzTEx7d8+nOe5xrTMxlpWIOyvNaBiMYgeVQPQ41QsgE8v8RCeK73EH+W/FntyuTf
	 dULWZwxsF34svuXlG0I3H9Y8kZltdVavzMk2FL/6zshDYglBNAklcIN6GIn1bVH7ObCIL
	 Nvx3EHD2UbmcX6Jo4lVPbvuD+4MvqAlFhYeWYeOWv66j49o1QWBfYuS/EVtcF0EnTsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=hOQnzzw+;
	arc=none smtp.remote-ip=95.215.58.228
Received: from out-228.mta1.migadu.com (out-228.mta1.migadu.com [95.215.58.228])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26478606A31F
	for <linux-sound@vger.kernel.org>; Mon, 28 Dec 2026 10:12:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26478606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=hOQnzzw+
X-Envelope-To: linux-sound@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=d+RrOF1ebF7tGYxeEwy8XGezAZNVHisnJWmMTFOUDhE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798452772; v=1; x=1799057572;
 b=hOQnzzw+6QlQ2r2A5mtiAKg98g3KGihkN6Pg98DE01RE9w4l+Ax8yZL3FBZCU1VVBWNjuY57
 +Rc2JCcOG52YRqDO7UrUpub/6rIULko/MHFtSqZQGVOvbgJMkv7/v8Kvru/8sHob0IzM5mRyoL2
 zNdz15TGJkQpgJGDwpaSElYg=
X-Envelope-To: linux-sound@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id aa1eb81222ad74ce;
	Mon, 28 Dec 2026 10:12:52 +0000
X-Mizu-Trace-ID: aa1eb81222ad74ce
X-Migadu-Flow: FLOW_OUT
Message-ID: <febfa787-ab0c-437f-8217-5f294bca2516@linux.dev>
Date: Mon, 28 Dec 2026 11:10:03 +0100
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
Subject: Re: [PATCH v3 02/11] soundwire: amd: add ACP7B/7E/7F hardware backend
To: "Mukunda,Vijendar" <vijendar.mukunda@amd.com>, vkoul@kernel.org
Cc: yung-chuan.liao@linux.intel.com, Sunil-kumar.Dommati@amd.com,
 venkataprasad.potturu@amd.com, Syed.SabaKareem@amd.com,
 Mario.Limonciello@amd.com, Poojitha.N@amd.com, deep.harsora@dell.com,
 Richard.Gong@amd.com, linux-sound@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261217111601.3595292-1-Vijendar.Mukunda@amd.com>
 <20261217111601.3595292-3-Vijendar.Mukunda@amd.com>
 <88d88cfe-b4e4-495b-b5f4-70c1f10ae0cb@linux.dev>
 <6f24dd28-f335-47ba-a399-77cb459ff998@amd.com>
 <22f9454e-959c-4495-a038-83de5606ef2d@linux.dev>
 <100b4157-fa4d-457c-b977-033a0846b3b4@amd.com>
 <2329eb65-cf9c-4f95-9479-1c585d275853@linux.dev>
 <f56cd7a7-f085-4695-a6df-94687a68f4db@amd.com>
Content-Language: en-US
From: Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>
In-Reply-To: <f56cd7a7-f085-4695-a6df-94687a68f4db@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 12/28/26 04:15, Mukunda,Vijendar wrote:
> 
> 
> On 12/27/26 14:44, Pierre-Louis Bossart wrote:
>>> The concern is a specific corner case: clock scaling with a fixed
>>> frame shape, where only the clock frequency changes (for example,
>>> frame fixed at 64x8, clock 3.072 MHz to 6.144 MHz). If the new
>>> stream's DMA starts before the bank switch commits, bus clash
>>> errors are reported, and the bitslot overlap between the new
>>> stream and the existing stream causes the existing stream's audio
>>> data to get corrupted. When the new stream is closed, the
>>> existing stream audio is restored cleanly.
>> Humm, does anyone actually care about this corner case? It's allowed by
>> the SoundWire spec, but it makes more sense to keep the frame *rate*
>> constant rather than to keep the frame *shape* constant. It's also a lot
>> more intuitive, i.e. when you increase the bus clock by 2x you make the
>> frame 2x larger by doubling the number of columns (except for the 12MHz
>> case).
> Yes — AMD ACP7x platforms require fixed frame shape support.
> Some platform configurations define the frame shape (rows and
> columns) via ACPI, and only the clock frequency changes when
> additional bandwidth is needed. This is a real hardware
> requirement, not a theoretical corner case.
> 
> The AMD SoundWire bandwidth calculation is fundamentally
> different from Intel's. Intel's sdw_compute_bus_params()
> derives the number of columns from a fixed frame rate target.
> AMD's amd_acp7x_sdw_compute_bus_params() selects a
> pre-defined frame shape based on clock frequency — the frame
> rate is a result of the selection, not a fixed target. As a
> result, AMD does not mandate a fixed frame rate.
> 
> AMD ACP7x platforms support both dynamic frame shape and
> fixed frame shape with clock scaling, selected via the
> dynamic_frame ACPI property.

If ACP7x support both dynamic frame shape and fixed frame shape, is
there any reason why the fixed frame shape would be selected?

> Both the 48 MHz and 49.152 MHz clock families support
> constant and varying frame rates. In dynamic frame mode,
> when the frame shape is selected to maintain a constant
> frame rate, both families achieve this. The 49.152 MHz
> family, for example, maintains a constant 48,000 fps by
> doubling columns as the bus clock doubles:
>   64x2 at 3.072 MHz bus clock
>   64x4 at 6.144 MHz bus clock
>   64x8 at 12.288 MHz bus clock
>
> Dynamic frame mode works correctly without any delay in
> post_bank_switch.

That makes the fixed frame shape even less desirable, no?

Even if you want to support this mode, then why not add an if test to
only add the delay for the static frame shape?


