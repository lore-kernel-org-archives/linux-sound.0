Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796160993;
	b=kHOYl8ydYb4rzmUMRPgQSMiIKGMjqTIwq7lbKjTZ04fVl0Eb1YdLnpeTESr0U5+sdoV5
	 4Bsx697DeU8CWPel2JQC6SrJAASsI9xYotM/EW2xLBqKrLqR74nxyNbbuoF9ssPOiaQPe
	 4pognwL0AdDCEE0hJoC/ryJxZADo4k9X5Owt3iV1m84y7Cc4UJfZ+wltIXvVb2RZBFBPi
	 bYlwWSdzPzpLG8HwUCxXiJ/lLK7xZxFEtn+0Ejcc+k5/FCPGT06qp6yDrXa9JeMWKbTGx
	 2C7eReoeR3r/zxvLXfG1DiNPxdyADj401uv4ui5Xy0U4r/V8cxnCqlqHCQonlyGuNAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796160993;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=phLpiRDpp6txpTeDv9s3TpiZ6SIRxLqZj4JqGQg0d1k=;
	b=xakw2EoDUtJhOuJXilFTebWhm0NK08NXliFeCIJSrHSsgWIc7LDweMWMBt4f5fe19mnH
	 TvoKWbW+n+mS9QJ9ViPRhIn8z9cKRz8kT72G3mdLVNx6jzi4UAM3xa7wcHUq+AkTSbZxu
	 4Tr7AxgVoMme084FN5kxCT77bvC01wsvQvDKj8idjZjwxeBmnHEaKhOaO3gca9xIc/6Kz
	 JOXGjyizgjss7mXhhYUYd9KER3b2q4X0EF51lgQajb/N1FuWF0V0o2UiPiobNjIK3vz0/
	 DTFNreyaOUGN4oFU3eKgv+au0YBYpQ8PIFgzFfWXr4PqH32+V86QpsNRb+sxepHqsgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mknqkPpO;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64F20606A322
	for <linux-sound@vger.kernel.org>; Tue,  1 Dec 2026 21:36:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64F20606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mknqkPpO
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-48e47347279so7544387f8f.1
        for <linux-sound@vger.kernel.org>; Tue, 01 Dec 2026 13:36:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796160992; x=1796765792; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=phLpiRDpp6txpTeDv9s3TpiZ6SIRxLqZj4JqGQg0d1k=;
        b=mknqkPpOLKvzlUPTuB0I3e8rgd8jzuf692jrGMmL3h/if4IUn9YpE8EYgBHTptHMB4
         S4bJ6PNEjiQSQRrNtivdSFTxM9zWUnVBeQX2xgm4i4gAgmoKQb2+6BKqZ3c/jytCbfVl
         jyPuSl/aer5dZLJwbyRVNjW+meJaeQgM1fVme9BtK8p47xf4QL84BDLpHVuJlPM7VTCc
         s9ErTmv+POdn0Z8iCe8RkBopdFxBw10IlesDv3foJ49WGRI0TCgMjQEOgmf3r4zCZ7hp
         B0BnzUetLTxkntY8kRnS0rjqLanfwGUoEjgI9AVmkn3doRd3gq0VmZEK+fhEfrgMsGzn
         hEHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796160992; x=1796765792;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=phLpiRDpp6txpTeDv9s3TpiZ6SIRxLqZj4JqGQg0d1k=;
        b=dFPfyNDG993hTLCPUEgxKXALthJQIlY/MoTEvw0xranTcuBfizOAYjcsE6S44wWGXD
         Er1GWsqHqqAs5i686cyJOgEL/DSDmqKg/69gneHk1/OEO19KZL6J47vZM7OIynBDVTjM
         Rnpr+nyzR5r9YuIB0OntJECFLhf5cBpp5KrC/IMKcoCDXC+pM/9gIM/gl004n27z+S3F
         VpFK6cyXkFBsMFBC/MmSOOV3o9Sh67SAEPc/8MeagTAbZdKGQwkr7aZDPl5PKrQArUfA
         TJDo/0KCX4nJNvUKmJSt95ZfsBX91N9Dkfo+nL8PlUVmv0uT/V0tvfynCIDoazE0dDpH
         46DQ==
X-Forwarded-Encrypted: i=1; AL+hErEwsXQue/xm8CyxxZ9m4FzI9Dy/DOPfFdxK3wvQfLogDJvBFQ8uRrpricRLn+PLRBMaqlOwUNM3+74euQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z8PPw44mEAv6LqQWu1SuVh1RF2pLnrwEaVifP7JBQelaisfZV4s
	78Wk3g+dAInmz5NQIluD0pL8Li/05dvprnSJbKH907bDjIZo6J8XMAK1
X-Gm-Gg: AZFdTZfhdAMq8a1G8BiiNngQajj+NcbYwCptVnY/SH50Al3vyyj0i2NToW6TP9Ho73r
	wA1kWaS4/TrOfwc//+k2KVTHEYC7Y5N4BhELLV46daIMf0w2EH7S689ZvzevkZNat82hUcit7S/
	nbnCBLud9c0e62OgqWWzMEQhlR0f9DUU8AtxU+UnqdI5xW0U5gmnJnaV8KBrmKNlD0g6/gxPQ7m
	JxLAbSL+zE/6ZcBWFaJnbiqPeMu2blIMrLAzKi21uTQGql5xnhUTJ3RqU8fl6/EdCep/IxeYf7o
	yJAeEEsTtrkJz700R5m8zUT0D8FP+VwLj6/Jqhf/HldWIzBVEgzx+B7Le9YZ9HX3x0Uyebzyo0y
	KVLcjaXLXxUq7mc/0I9BzxywEShEV/gynK7VX4SVpx/4NGLrblJzcbu3ch5EHI+Ywvdr09YbyGO
	4F6PF3aYbNu3fS0s1sAdRVryFKoZym/0aOzNhYCbMhDuD0mtHavvAg0s78B4a8UP/dOUeap9Mk4
	erkRo6d02rWJ+VQ58ooN8do3biu+NDknhbLtRLDEwxj53BYckcy4RO23eKmg6Y+2DDItbzPV7Ir
	KVb9t8PUA2C0fH6dHw17qG76ueEqjcL5mwZOZ1UWngJPnG2IKRF7r/HFmYb+QNXmqHOQnths92W
	USXBsG7HKoTKF7ner8yU=
X-Received: by 2002:a05:6000:2085:b0:49c:192f:cf20 with SMTP id ffacd0b85a97d-4abacfea524mr74549707f8f.6.1796160991751;
        Tue, 01 Dec 2026 13:36:31 -0800 (PST)
Received: from ?IPV6:2a02:2f00:10d:8e00:f464:a44a:1989:c4a1? ([2a02:2f00:10d:8e00:f464:a44a:1989:c4a1])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab658e2d55sm72398481f8f.5.2026.12.01.13.36.29
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 13:36:31 -0800 (PST)
Message-ID: <148781f6-ebff-42a8-9f3c-61e08fb0f609@gmail.com>
Date: Tue, 1 Dec 2026 23:36:28 +0200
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
Subject: Re: [PATCH 1/3] ASoC: wm8962: implement GPIO .get callback
To: Charles Keepax <ckeepax@opensource.cirrus.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
 Sebastian Krzyszkowiak <sebastian.krzyszkowiak@puri.sm>, elena.popa@nxp.com,
 cosmin.stoica@nxp.com, patches@opensource.cirrus.com,
 linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261127170039.663-1-laurentiumihalcea111@gmail.com>
 <20261127170039.663-2-laurentiumihalcea111@gmail.com>
 <aw1bjp6Dx90N8Zk7@opensource.cirrus.com>
Content-Language: en-US
From: Laurentiu Mihalcea <laurentiumihalcea111@gmail.com>
In-Reply-To: <aw1bjp6Dx90N8Zk7@opensource.cirrus.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hey Charles,

On 11/30/2026 1:18 PM, Charles Keepax wrote:
> On Fri, Nov 27, 2026 at 07:00:37PM +0200, Laurentiu Mihalcea wrote:
>> +	/*
>> +	 * only GPIO5/GPIO6 can be used as inputs! Note the difference between the GPIO
>> +	 * index and the register offset.
>> +	 */
>> +	if (offset != 4 && offset != 5) {
>> +		dev_err(component->dev, "Only GPIO5/GPIO6 can be used as inputs!\n");
>> +		return -EINVAL;
>> +	}
> I feel like it would be better to add a direction_input callback
> and fail there for the other GPIOs. Better to not allow setting
> the GPIO to an input than to error out whilst reading it.


Yeah, I think this makes sense. To be addressed in V2. Thanks!

