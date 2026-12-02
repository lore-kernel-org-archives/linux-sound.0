Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796217047;
	b=hdQsNM4TaTb77B/ZAIpwi9r+B+zPKfyYlvZbAF2SOjkL+nCRvXaBB7rOhbxNSINzmJ53
	 VihnlMHdQigpNiJOSUI5XuxVsr87ti9HTTq51V+joRfEwQCFWc/cltZQ8fBrN16I5CJxw
	 76YWwzg36XtRxebobVqEV+MiDOJATFNPLQq4vKDSKiom21x1hreLhS9AGtDshY+v00Koy
	 WcdDfbxeDswnUQwLTA4nM63z4TZ+4iCa2rKLpM74hWrnt8HgUM56DvVmpnzxjtQkvL1kQ
	 qCSsde1q0Qhfwq249JpuOc6AV80TyJZDTejumCc4eIcn0Y8a5ggJ7pcDjaa11LaFMnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796217047;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=NURehbO5X9p1Xt196bD3n55+sKFoOoC4tqiQZsPUYQs=;
	b=evxXJ2hUybjle0WgB8UAIvVwMaQwsCbXbbJJROhcp/jBLifcfPI0KhtXySDUGrTbKKK7
	 SRYn/tzDULbMpYLQJ3jbo+PgNNsMUqiPQRpMr6uuba8tzkZUz1juYObYsiEiPGLKK0k7r
	 tVCO3HUGZJ8GUTjw0jSWSuLFk6ULkrxD9iOgI/ZBc91mBJW14i4aiX4GkKY0Dw4H0WxwB
	 ypkUZb5hlvSl2V0Vqul0reFZDSSwzXigcbJU7j/ndFwlug07RA10RrQvIkIkZwkcaKq++
	 94cyjlYP03kEKm0ybpfDwkLtDIdUmDiODfcA13fBxiY5ZZzxrRNVtNy8akNqT1rYd/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RW7Gm3B0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E11B3606A31A
	for <linux-sound@vger.kernel.org>; Wed,  2 Dec 2026 13:10:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RW7Gm3B0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E079B1F000C1;
	Wed,  2 Dec 2026 13:10:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796217046;
	bh=NURehbO5X9p1Xt196bD3n55+sKFoOoC4tqiQZsPUYQs=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=RW7Gm3B0bxaGxZrSk3IAxT1Uc1QKMSwgA8mpAcGxHocxkf42dkrX0MobbUgdaqDkl
	 Ra7CxpDsS+5ksPOM4zoy7uMBQIIGn/U5LMsanrHP/j2unR+EWK2iihNFYGgl3BeMzt
	 2Nwz5IJE4WZSSSf4Tm6DqsWo8Wm5s2CQ1z2Jl1cIP2Xh/D4R3WU8WJ2fkjOKDJzooJ
	 UPXDcc4G3x3gg3vUT341H9um7hjKFcnxbdISajNvUrIrp82+eaxDdnmHwg04kLuOCm
	 d9sMiALJWn38TGFEW5X0ObLWLahmWbK1CdSS0NIuG9U0n9pJ5sGgZyzJIkXVY5275P
	 xlyjkmoYLh15A==
Message-ID: <1de22d69-ec28-453c-90f8-24f5f0f3d63e@kernel.org>
Date: Wed, 2 Dec 2026 14:10:38 +0100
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
Subject: Re: [PATCH 2/2] ASoC: wm8994: Put the MCLK clocks when the codec is
 unbound
To: Charles Keepax <ckeepax@opensource.cirrus.com>
Cc: arina.kharlamova@mbzuai.ac.ae, Kevin Lu <kevin-lu@ti.com>,
 Baojun Xu <baojun.xu@ti.com>, Sen Wang <sen@ti.com>,
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
 Peter Rosin <peda@lysator.liu.se>,
 Sylwester Nawrocki <s.nawrocki@samsung.com>,
 Shenghao Ding <shenghao-ding@ti.com>, linux-sound@vger.kernel.org,
 patches@opensource.cirrus.com
References: <20261201-s2p-lpr-asoc-v1-0-bd21e3a7a9ae@mbzuai.ac.ae>
 <20261201-s2p-lpr-asoc-v1-2-bd21e3a7a9ae@mbzuai.ac.ae>
 <60ac068f-94d1-43fe-89ba-8c6868e66d7d@kernel.org>
 <axAHzIYdefdhQ+kY@opensource.cirrus.com>
From: Krzysztof Kozlowski <krzk@kernel.org>
Content-Language: en-US
Autocrypt: addr=krzk@kernel.org; keydata=
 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
In-Reply-To: <axAHzIYdefdhQ+kY@opensource.cirrus.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 02/12/2026 12:58, Charles Keepax wrote:
> On Wed, Dec 02, 2026 at 12:24:29PM +0100, Krzysztof Kozlowski wrote:
>> On 01/12/2026 20:25, Arina Kharlamova via B4 Relay wrote:
>>>  static int wm8994_probe(struct platform_device *pdev)
>>>  {
>>>  	struct wm8994_priv *wm8994;
>>> @@ -4720,13 +4727,17 @@ static int wm8994_probe(struct platform_device *pdev)
>>>  	wm8994->mclk[WM8994_MCLK1].id = "MCLK1";
>>>  	wm8994->mclk[WM8994_MCLK2].id = "MCLK2";
>>>  
>>> -	ret = devm_clk_bulk_get_optional(pdev->dev.parent, ARRAY_SIZE(wm8994->mclk),
>>> -					 wm8994->mclk);
>>> +	ret = clk_bulk_get_optional(pdev->dev.parent, ARRAY_SIZE(wm8994->mclk),
>>> +				    wm8994->mclk);
>>
>>
>> I don't get why the clocks are get on the parent device, looks like some
>> copy-paste code, so I think this should be fixed instead by
>> devm_clk_bulk_get_optional() on this device, not on the parent.
> 
> I believe this is because its an MFD and uses a node for
> the whole chip. Maybe could do something with copying the fwnode
> to the child first the getting against yourself but not really
> thought through if that would work.

Indeed

Best regards,
Krzysztof
