Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796030422;
	b=1uyfW9uup6vuz8vmCy1b73XOyB6IrkS9eP24YFQXmk8Ck4TcGY3m+t17Gmdj+eH8cPGI
	 AhXHo2vjxS5B8P3RELMzzPzwYdboBt8aSv5bU7FmegNLQjLq/5ntJDIu070pPrjKyndJq
	 lE8P+cJPwOV02nijeoJdl82hXm2dIseDaoAw16lHBbgftjJUEQdlpXutfKgOtWue5J95V
	 cLQ8oBGYN0J2i7RVdM+hm59Pn0SGmvsMRdO/asn9wNDTa0kgZnu8dcX6uBG/UcGOK0lSf
	 O6uiUgQzU0r2AN8sScioL0O9cTPJsuIq8ExhgOdP1noyPnrSC+vzHJ6wcEOdcOBn2FA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796030422;
	h=DMARC-Filter:X-UUID:X-CID-P-RULE:X-CID-O-INFO:X-CID-META:X-CID-BVR:
	 X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=mGEgikk+92Lj4feronIQdn/fiOqRPxHl1Q/shCE0GLw=;
	b=LDzzd5bmCtX9qo9X2HXgJKfCPnGbll/cq3v9Os3nCRj0eozJvJxbgoJZHCO+mKjNh5Ph
	 IgscoFNmMZ8oXYrMXuasSMyh+IU5u0S1qHZyy3Jt19gFgnqIplK8f70YrbXGCslOygZWM
	 D1dA691dI7BbFh54fFILtZqdSwj3Z7/CJ2CLckcCbX1RHdx6/ai2G+pn5dZdJyiMmTChO
	 Bzj4gmtaprzHkxi+/ghuOMKQdF4dH9DZW4JaStjEhVAGSM13Fh3n8YW8aDb9ybUgFefac
	 9nTq8PEuSel4LGW7mrUMHovUFe6xPiOplNVnXBjBtMntCwts6gaAdfUf+9adzqUbaEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D24E8606A33F
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 09:20:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D24E8606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 3faf0686ec9f11f19a56ed5b684f684d-20261130
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:6bd7da4a-a8b8-42ac-9f3f-437bd0f1793d,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:7db8b62,CLOUDID:0663a37d1af0685ee4765e98679ca64d,BulkI
	D:nil,BulkQuantity:0,SF:80|81|82|83|102|865|898,TC:nil,Content:0|15|50|99,
	EDM:-3,IP:nil,URL:99|1,File:nil,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0
	,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR,TF_CID_SPAM_ULS
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 3faf0686ec9f11f19a56ed5b684f684d-20261130
X-User: lijun01@kylinos.cn
Received: from [172.30.70.202] [(10.44.16.150)] by mailgw.kylinos.cn
	(envelope-from <lijun01@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_128_GCM_SHA256 128/128)
	with ESMTP id 571146709; Mon, 30 Nov 2026 17:20:13 +0800
Message-ID: <7eafee45-66f1-4b8c-86ae-022df4a7d5df@kylinos.cn>
Date: Mon, 30 Nov 2026 17:20:11 +0800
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
Subject: Re: [PATCH v2] ASoC: loongson: Check sysclk in hw_params
To: Binbin Zhou <zhoubinbin@loongson.cn>, lgirdwood@gmail.com,
 broonie@kernel.org, perex@perex.cz, tiwai@suse.com,
 linux-sound@vger.kernel.org, Binbin Zhou <zhoubb.aaron@gmail.com>
References: <20261130080038.789541-1-lijun01@kylinos.cn>
 <1441643b-65f4-4665-af7b-51b89e297ef3@loongson.cn>
Content-Language: en-US
From: lijun <lijun01@kylinos.cn>
In-Reply-To: <1441643b-65f4-4665-af7b-51b89e297ef3@loongson.cn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

The mclk_fs == 0 branch causes set_sysclk to be skipped, leaving sysclk 
at its initial value of 0 when entering loongson_i2s_hw_params() .

2026/11/30 16:39, Binbin Zhou :
> Hi Jun:
>
> Thanks for your patch
>
> On 2026/11/30 16:00, Li Jun wrote:
>> loongson_i2s_hw_params() uses i2s->sysclk as a divisor when computing
>> the bclk and mclk ratios, so a zero sysclk would cause a division by
>> zero.
>> Return -EINVAL before the revision switch when sysclk is zero.
>>
>> Fixes: d84881e06836 ("ASoC: Add support for Loongson I2S controller")
>> Signed-off-by: Li Jun <lijun01@kylinos.cn>
>> ---
>> changelogs:
>> --add Fixes message.
>> ---
>>   sound/soc/loongson/loongson_i2s.c | 5 +++++
>>   1 file changed, 5 insertions(+)
>>
>> diff --git a/sound/soc/loongson/loongson_i2s.c 
>> b/sound/soc/loongson/loongson_i2s.c
>> index 438bbae0888f..76741ec139fe 100644
>> --- a/sound/soc/loongson/loongson_i2s.c
>> +++ b/sound/soc/loongson/loongson_i2s.c
>> @@ -73,6 +73,11 @@ static int loongson_i2s_hw_params(struct 
>> snd_pcm_substream *substream,
>>       u32 mask;
>>       u32 val = 0;
>>   +    if (!sysclk) {
>> +        dev_err(i2s->dev, "invalid sysclk\n");
>> +        return -EINVAL;
>> +    }
> I think this check is unnecessary.
>
> Based on the function call path:
> loongson_card_hw_params() --> loongson_i2s_set_dai_sysclk()
> it is clear that the check for `ls_card->mclk_fs` in 
> `loongson_card_hw_params()` is sufficient[1].
>
> [1]: 
> https://elixir.bootlin.com/linux/v7.3/source/sound/soc/loongson/loongson_card.c#L139
>> +
>>       switch (i2s->rev_id) {
>>       case 0:
>>           bclk_ratio = DIV_ROUND_CLOSEST(clk_rate,
>
