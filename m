Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=114.242.206.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796027991;
	b=M6Lg9lszPNUGSZTHxPJZM5FDzmbMw5NmXZ7M6twEOuxf23eK2Y0oBHhovSOxLy0AWK/K
	 mVEd4RH7sByXT7Rqecyz582GeLYljPW95U+M6PW3b38ET2Bt8tjEIwGi7k+iP30d4J+vX
	 m5aAiTDmloUKfImsooi4mN1XFNyvrAVEMRDvp7dw4mfzj7yfMGjV4sFT5lfuksaoGPeng
	 04gam+fiTqFswQ6mGR5wvg1eSg28rk6HjHUeU6Wm0PSugso27geKMzgWvA7GVoA4iSfPE
	 29iUlfllZDtBJ6DfuNjo+RxXACiO2fCK1Gi0Ao4AUNzRXGaSEYwjghfIXn54oBb2xhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796027991;
	h=DMARC-Filter:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-CM-SenderInfo:
	 X-Coremail-Antispam;
	bh=N3d5LK9x5JUNQ5T2aYN2b5pKcPbmU43WlpOaEdRKUgA=;
	b=Gdv2c1gVf4sfpimXwG+zRPh/0d0ZrECERvePY4+KSmMKV7Rp5t82k+X9wdy6HUwi6Cve
	 RTs3KNWzVLZBeJ95bl4XC7+gR1WjpeN/9yy9wkhHEGy9wxH/odFsDLd9H4fr+lcFk+8x9
	 uCC26NAxDYxTcvx3+L6Rioqn2YcOTygy/IjE/+Pq+zJ/6Gkw7y0Y4zqviwiEW5N5M1+Ar
	 pcCc0p3YxGM4jBj2pagEBwpjhuCrq/lwZ3URVBXTWrX2XAhuMG37dJdTib7xhdPAguP/+
	 7U/OY7JL83WwPlMb5iNvKn3Q2q5WXYlWC9p+9xDkVwBYn7h6nxyYrXPPeXzLpc8rwxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=loongson.cn;
	spf=pass smtp.mailfrom=loongson.cn;
	arc=none smtp.remote-ip=114.242.206.163
Received: from mail.loongson.cn (mail.loongson.cn [114.242.206.163])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 21B55606A31C
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 08:39:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21B55606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=loongson.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=loongson.cn
Received: from loongson.cn (unknown [223.64.69.66])
	by gateway (Coremail) with SMTP id _____8DxFbVLNg1razgkAA--.8749S3;
	Mon, 30 Nov 2026 16:39:39 +0800 (CST)
Received: from [127.0.0.1] (unknown [223.64.69.66])
	by front1 (Coremail) with SMTP id qMiowJDxBc1CNg1r6Tk4AA--.17494S2;
	Mon, 30 Nov 2026 16:39:32 +0800 (CST)
Message-ID: <1441643b-65f4-4665-af7b-51b89e297ef3@loongson.cn>
Date: Mon, 30 Nov 2026 16:39:30 +0800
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
To: Li Jun <lijun01@kylinos.cn>, lgirdwood@gmail.com, broonie@kernel.org,
 perex@perex.cz, tiwai@suse.com, linux-sound@vger.kernel.org,
 Binbin Zhou <zhoubb.aaron@gmail.com>
References: <20261130080038.789541-1-lijun01@kylinos.cn>
From: Binbin Zhou <zhoubinbin@loongson.cn>
In-Reply-To: <20261130080038.789541-1-lijun01@kylinos.cn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CM-TRANSID:qMiowJDxBc1CNg1r6Tk4AA--.17494S2
X-CM-SenderInfo: p2kr3uplqex0o6or00hjvr0hdfq/1tbiAQEHCGsM2X0J1QAAsQ
X-Coremail-Antispam: 1Uk129KBj93XoW7KF4rZFy5tr1fCF4kXF1xtFc_yoW8Gw47pw
	nxC390gr45tFy3A3ZIqr4rJryrA345CFnrWa17t34UGr9Iv3ZY934xGF4UXrW7uFy5Ga4j
	vry8GrW8GFyDGacCm3ZEXasCq-sJn29KB7ZKAUJUUUU7529EdanIXcx71UUUUU7KY7ZEXa
	sCq-sGcSsGvfJ3Ic02F40EFcxC0VAKzVAqx4xG6I80ebIjqfuFe4nvWSU5nxnvy29KBjDU
	0xBIdaVrnRJUUU9jb4IE77IF4wAFF20E14v26r1j6r4UM7CY07I20VC2zVCF04k26cxKx2
	IYs7xG6rWj6s0DM7CIcVAFz4kK6r1Y6r17M28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48v
	e4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_JFI_Gr1l84ACjcxK6xIIjxv20xvEc7CjxVAFwI
	0_Jr0_Gr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwVC2z280aVCY1x0267AK
	xVW8Jr0_Cr1UM2kKe7AKxVWUXVWUAwAS0I0E0xvYzxvE52x082IY62kv0487Mc804VCY07
	AIYIkI8VC2zVCFFI0UMc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWU
	AVWUtwAv7VC2z280aVAFwI0_Gr0_Cr1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcVAKI4
	8JMxAIw28IcxkI7VAKI48JMxC20s026xCaFVCjc4AY6r1j6r4UMxCIbckI1I0E14v26r1Y
	6r17MI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7
	AF67AKxVWUAVWUtwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r1j6r1xMIIF0xvE
	2Ix0cI8IcVCY1x0267AKxVWUJVW8JwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcV
	C2z280aVAFwI0_Gr0_Cr1lIxAIcVC2z280aVCY1x0267AKxVW8JVW8JrUvcSsGvfC2Kfnx
	nUUI43ZEXa7IU8uuWJUUUUU==

Hi Jun:

Thanks for your patch

On 2026/11/30 16:00, Li Jun wrote:
> loongson_i2s_hw_params() uses i2s->sysclk as a divisor when computing
> the bclk and mclk ratios, so a zero sysclk would cause a division by
> zero.
> Return -EINVAL before the revision switch when sysclk is zero.
> 
> Fixes: d84881e06836 ("ASoC: Add support for Loongson I2S controller")
> Signed-off-by: Li Jun <lijun01@kylinos.cn>
> ---
> changelogs:
> --add Fixes message.
> ---
>   sound/soc/loongson/loongson_i2s.c | 5 +++++
>   1 file changed, 5 insertions(+)
> 
> diff --git a/sound/soc/loongson/loongson_i2s.c b/sound/soc/loongson/loongson_i2s.c
> index 438bbae0888f..76741ec139fe 100644
> --- a/sound/soc/loongson/loongson_i2s.c
> +++ b/sound/soc/loongson/loongson_i2s.c
> @@ -73,6 +73,11 @@ static int loongson_i2s_hw_params(struct snd_pcm_substream *substream,
>   	u32 mask;
>   	u32 val = 0;
>   
> +	if (!sysclk) {
> +		dev_err(i2s->dev, "invalid sysclk\n");
> +		return -EINVAL;
> +	}
I think this check is unnecessary.

Based on the function call path:
loongson_card_hw_params() --> loongson_i2s_set_dai_sysclk()
it is clear that the check for `ls_card->mclk_fs` in 
`loongson_card_hw_params()` is sufficient[1].

[1]: 
https://elixir.bootlin.com/linux/v7.3/source/sound/soc/loongson/loongson_card.c#L139
> +
>   	switch (i2s->rev_id) {
>   	case 0:
>   		bclk_ratio = DIV_ROUND_CLOSEST(clk_rate,

-- 
Thanks.
Binbin

