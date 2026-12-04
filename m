Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796389098;
	b=u7N8wrXMJBMG4i2RKDZWSnI/7MTScpmJvUOddmclLORjvUBdTKZFMknApHLtjzNOsScM
	 Oq54C5q3nrCMPIb/lQb2INEwKgjJwxHXf3WCIj1D0leaz/wcgtOV5/jrKxUS76jYf6/YQ
	 jyaawftlqDwWgr0V0x+TDO4Qh/RGO32xSOKlHjx7uHHtF0t23LHr7ugXO5Re/uk79H6am
	 GuwCMVes2YrKaJCvZg4EtuPeEWygKE/miy7GdUrhdwvBQWWzPKkveaIylOgbj9/MDMXFr
	 EHEoOPEeSER2BT7b7ZMdmJG8uWzUBjGOCen2enc0g68yCenlBUDPhn/x51F0oKYyxUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389098;
	h=DMARC-Filter:X-UUID:X-CID-P-RULE:X-CID-O-INFO:X-CID-META:X-CID-BVR:
	 X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:Content-Language:To:Cc:
	 References:From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=iDR3ThFK/S62uOanyGCQWcjrAs9vBkPWH+oFh1k0/wY=;
	b=p9LbZGjw0NzwbQ6vMVH8cJ2EsQa6SwJyNjhkDBzilq4ZD5+sMhHKUnv81zJPac06dnZ2
	 t3mB8GKv5tXz2qq3Ed8Rq/AMwLL7Nmskph+HbRYPXcnx/Uqi6/rQ4RBpPX223+5Txh8DE
	 sNELS3E6qLDfE/5mWneIK5J/AUGnUcI0TPotxaVZrya/+tCEqgM7a85zndqVBMKAOOAnF
	 S/6TLd9h6VtiDP3RG5GpLTsfFGSpcItPEvbfR6IaEScNQ9laNZjwE6cuAWaVe6EVf7pK8
	 7ML/RMUJYvEMBo5J/Skuf6Vp7r+HNRoU8pnV4e172JmdRiO8BWH+Nv/qF81Q/oVYFBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 903B8606A32F
	for <linux-sound@vger.kernel.org>; Fri,  4 Dec 2026 12:58:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 903B8606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 5ab7910aefe211f19a56ed5b684f684d-20261204
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:1909173b-fe5a-4348-8c9e-2366bc950ecd,IP:0,U
	RL:0,TC:0,Content:1,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:1
X-CID-META: VersionHash:7db8b62,CLOUDID:f1013babb64c6041cf9c0a2aa473abe3,BulkI
	D:nil,BulkQuantity:0,SF:80|81|82|83|102|865|898,TC:nil,Content:4|15|50|99,
	EDM:-3,IP:nil,URL:0,File:nil,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OS
	A:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 5ab7910aefe211f19a56ed5b684f684d-20261204
X-User: lijun01@kylinos.cn
Received: from [172.30.70.202] [(10.44.16.150)] by mailgw.kylinos.cn
	(envelope-from <lijun01@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_128_GCM_SHA256 128/128)
	with ESMTP id 1707227033; Fri, 04 Dec 2026 20:58:08 +0800
Message-ID: <b1c3931c-4e81-4ef3-8bc8-f0219bf23ba7@kylinos.cn>
Date: Fri, 4 Dec 2026 20:58:06 +0800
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
Subject: Re: [PATCH] ASoC: adau-utils: Fix divide-by-zero when freq_in is zero
Content-Language: en-US
To: =?UTF-8?Q?Alvin_=C5=A0ipraga?= <alvin.sipraga@analog.com>
Cc: lars@metafoo.de, nuno.sa@analog.com, lgirdwood@gmail.com,
 broonie@kernel.org, perex@perex.cz, tiwai@suse.com,
 linux-sound@vger.kernel.org
References: <20261202092812.2283516-1-lijun01@kylinos.cn>
 <axKaGpozYiJ7bOvv@analog.com>
From: lijun <lijun01@kylinos.cn>
In-Reply-To: <axKaGpozYiJ7bOvv@analog.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

I am patching a theoretical bug.

2026/12/4 18:48, Alvin Šipraga :
> On Wed, Dec 02, 2026 at 05:28:12PM +0800, Li Jun wrote:
>> adau_calc_pll_cfg() uses freq_in as a divisor without validating it.
>> With a non-zero freq_out and freq_in = 0, freq_out % freq_in causes a
>> divide-by-zero exception.
>> Both adau17x1 and adau1372 call the helper at probe time with the rate
>> returned by clk_get_rate(), in clk_get_rate():
>> 	 if (!clk)
>>      		return 0;
> I suppose it would make sense to catch this error earlier in those
> drivers, but this is also valid.
>
> Curious if you hit this issue in real life, or if you're patching a
> theoretical bug?
>
> Reviewed-by: Alvin Šipraga <alvin.sipraga@analog.com>
>
>> if the rate returned by clk_get_rate() is 0, call adau_calc_pll_cfg in
>> adau17x1_probe and adau1372_setup_pll causes a divide-by-zero.
>>
>> Fixes: 0eadaa9ce2aa ("ASoC: adau: Factor out shared PLL configuration code")
>> Signed-off-by: Li Jun <lijun01@kylinos.cn>
>> ---
>>   sound/soc/codecs/adau-utils.c | 3 +++
>>   1 file changed, 3 insertions(+)
>>
>> diff --git a/sound/soc/codecs/adau-utils.c b/sound/soc/codecs/adau-utils.c
>> index 836940f2ab92..875dea223ee5 100644
>> --- a/sound/soc/codecs/adau-utils.c
>> +++ b/sound/soc/codecs/adau-utils.c
>> @@ -24,6 +24,9 @@ int adau_calc_pll_cfg(unsigned int freq_in, unsigned int freq_out,
>>   		m = 0;
>>   		div = 0;
>>   	} else {
>> +		if (!freq_in)
>> +			return -EINVAL;
>> +
>>   		if (freq_out % freq_in != 0) {
>>   			div = DIV_ROUND_UP(freq_in, 13500000);
>>   			freq_in /= div;
>> -- 
>> 2.25.1
>>
