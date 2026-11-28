Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.248
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795893146;
	b=OtuJvt44igXo5JOxZQiVUTrguDyUJ1/ZU6ad5vAg0vIM9ywInR97MTH4BLEEUdFH1Cgr
	 EPKukPhw99YpvU8RsIolDJ7s1OSrysfjaSFxdAiGSfmLI9HxELV9ix3cep206n94+cOKG
	 gpAX51bIeJG8LCvde6gpDj9DTnlLqjF0OrziOpB78pkARo26j9qsAX3FL40w+xYRkaGBk
	 C55mlaU92hDwuX7AbO/fMV4hvf6zsXD8eABmFkBWThjVPRJicU+d8qprwUNvws1P4H611
	 y79cFl4xpXUX5BbZ13zV4R+HCiZ5QnoIg0kyTq1h3TNHScoR4dSwHbbL+o2iitNCArQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795893146;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=YXq08i5VhOlOyOnUfeOXATU1bCtCL1/4ucjI9N9pX24=;
	b=LW5BP7wURI49UJjhoEXzTgU+8beLVtldJHUMKktIE3qeLgBQHtc7lXI+htYM9RrJ/VsB
	 9ChWphll/kTqUPrR7UfuoTVc6jv+P6FBT5XrwcWPbOcj4hUTcCWB+i3AChD/9fYxERIl9
	 wgk2O0JBkuXnZKgSU3oSbYO6JgH81+QHz8ddMyiOG7dtOrOjMxY+QZk4mBJmSb7hWUtrU
	 N/TO4jpep691J9+nYvphtMVqycaMSUXErhKkgtpJJBC7gkJlz9nNLNR4TUj52bzItkKYG
	 fBR2Vf31BkzupAyjuaEVH+stATRM99ea1DbT4Ia1P54XEst2rBq4PB5BT4nPtmGlbyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=LmkOnsCa;
	arc=none smtp.remote-ip=95.215.58.248
Received: from mta1.migadu.com (out-248.mta1.migadu.com [95.215.58.248])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78050606A31C
	for <linux-sound@vger.kernel.org>; Sat, 28 Nov 2026 19:12:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78050606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=LmkOnsCa
X-Envelope-To: linux-sound@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=CfVgOrH0XXa4YazJWm4LTuCtO5/eZT7AW6TbcTaSJ5A=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1795893142; v=1; x=1796497942;
 b=LmkOnsCaFQ2OpcTFZAmU++n8TyHyJz98T2F8LFXHrw9rZq+2KvYOze6juJ4W8Zw2EkdOknTi
 mewsv4QGaJbmJV6A4PDUSSJPYTF/f+/VwapU7BMcVZRET3X4XZDMXI1CCV5RS9tkQcMWd5rldr0
 JUz+edZ2TeyWHtGPgIVmt4tU=
X-Envelope-To: linux-sound@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 07b7a0be2df1316c;
	Sat, 28 Nov 2026 19:12:22 +0000
X-Mizu-Trace-ID: 07b7a0be2df1316c
X-Migadu-Flow: FLOW_OUT
Message-ID: <f2786136-80b1-47f8-97a0-66beb327f6ef@linux.dev>
Date: Sat, 28 Nov 2026 20:11:46 +0100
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
Subject: Re: [PATCH] soundwire: bus: detect SDCA cascade on peripherals
 reporting class_id 0
To: Gopi Chandra Sekhar Reddy Kanala <gopi.kanala@oss.qualcomm.com>,
 Vinod Koul <vkoul@kernel.org>, Bard Liao <yung-chuan.liao@linux.intel.com>
Cc: linux-sound@vger.kernel.org, ckeepax@opensource.cirrus.com,
 linux-kernel@vger.kernel.org
References: <20261128-sdw-sdca-cascade-v1-1-a97540779103@oss.qualcomm.com>
Content-Language: en-US
From: Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>
In-Reply-To: <20261128-sdw-sdca-cascade-v1-1-a97540779103@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 11/28/26 09:03, Gopi Chandra Sekhar Reddy Kanala wrote:
> sdw_handle_slave_alerts() only reads DP0_INT, and so can only ever see
> SDCA_CASCADE, when the peripheral enumerates with a non-zero class_id.
> That is what the SDCA amendment requires, and it holds for most SDCA
> peripherals.
> 
> A peripheral that enumerates with DevId_5 == 0 has its SDCA interrupts
> left invisible to the bus driver: SDCA_CASCADE is never read, so
> slave_notify is never set from it, and if the peripheral also masks
> SCP_INT1.IMPL_DEF there is no other path to it either. Neither
> handle_nested_irq() nor .interrupt_callback() is ever reached and the
> SDCA regmap-irq handlers for its Functions never run, so interrupt
> driven features such as jack detection silently do nothing. WCD9378 is
> one such peripheral.
> 
> Fall back to sdca_data.num_functions when class_id is zero. It is
> already maintained for every SDCA peripheral: the ACPI path fills it in
> from the DisCo tables, and a peripheral with no DisCo enumeration seeds
> it from its own .probe, in both cases long before an SDCA interrupt can
> be unmasked. No new property or quirk is needed, and nothing changes
> for a peripheral that reports its class_id correctly.

This would work to cover this very odd corner case.

Just wondering if it could be improved to only deal with SDCA cascade
*if* there are actually interrupts reported. the num_functions > 0
criterion is rather broad, a device such as a simple amplifier could be
built in such a way that no interrupts are reported, ever. With the
suggested solution one would read a register for no good reason. It's
not that bad, but it's not great either.

> Signed-off-by: Gopi Chandra Sekhar Reddy Kanala <gopi.kanala@oss.qualcomm.com>
> ---
> A follow-up ASoC series enabling jack detection on the WCD9378 SDCA
> codec depends on this at runtime; there is no build dependency and it
> will be posted separately once this is applied.
> ---
>  drivers/soundwire/bus.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/soundwire/bus.c b/drivers/soundwire/bus.c
> index aeaae5a57c89..4a88b2af7447 100644
> --- a/drivers/soundwire/bus.c
> +++ b/drivers/soundwire/bus.c
> @@ -1693,7 +1693,7 @@ static int sdw_handle_slave_alerts(struct sdw_slave *slave)
>  		goto io_err;
>  	}
>  
> -	if (slave->id.class_id) {
> +	if (slave->id.class_id || slave->sdca_data.num_functions) {
>  		ret = sdw_read_no_pm(slave, SDW_DP0_INT);
>  		if (ret < 0) {
>  			dev_err(&slave->dev,
> @@ -1833,7 +1833,7 @@ static int sdw_handle_slave_alerts(struct sdw_slave *slave)
>  			goto io_err;
>  		}
>  
> -		if (slave->id.class_id) {
> +		if (slave->id.class_id || slave->sdca_data.num_functions) {
>  			ret = sdw_read_no_pm(slave, SDW_DP0_INT);
>  			if (ret < 0) {
>  				dev_err(&slave->dev,
> 
> ---
> base-commit: 909ef7a9a30fa139e69e555e3606680f5cca7726
> change-id: 20261128-sdw-sdca-cascade-8c6ab0089ffb
> 
> Best regards,
> --  
> Gopi Chandra Sekhar Reddy Kanala <gopi.kanala@oss.qualcomm.com>
> 

