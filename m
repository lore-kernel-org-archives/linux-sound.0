Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797288614;
	b=EgHDNTmDd7nFXYXgchZN3PdtOQRfgsVDnj8cSU2J1YBvbvPnlhifZvD4ASld0f34RyA1
	 8G8QZ4//K6XCv5OoA6Fh3O+7ASnW8BC5f3aQRB2Wo0kh3+7lM67lpiNl2C3CV0DyuWpdu
	 LXX3zunERutOW/0UwAXcmXEEsf8Fr1Qd7j57JJZK+XQM5PzNE3wrEd9bah918rOR9CJ3f
	 oWZei95eNg829Tj200XuIBw/5ZZFSxlpF92C/XruNHejmLqUZnm2WhwJItw6c8ZwR0I91
	 TP6/Smi+Q7Hw4ZUYVB+kK078VPS4jmZ5MDrR9e8n2HTz3/+y6NEb6TSepqeZj4+dETg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797288614;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=fFzOL8pMprn/mlZ9AVXrb/SWF3Rsu7veLol1Pr+IwD8=;
	b=wYKcNMemhrerN8oO3GVHwBWbwsoU3rqrjEPWNdwbRSXUulr8VhwOSJCliZL3y9Ht6ets
	 w3uc09vy81wRiu6mfk5r6L6HKSj3FolX+cwxkt4AS0/DH6aPzAWrhW4OOe5KCmKUGMSXf
	 opEJ0XRzpUOwDObFGGMseM8qdYPd8QKo+wJzJSZBYrUHfx6ygAscVrP7ZyZLHIj25RV4Z
	 sgMxsw8jkWwpoRmzcT10VMmPfDJYgWKNRKpzaGs5+CV9jtetCT+hNmp6ZfDwwNCTbNFCj
	 F4/wuQ1gXMyO1MZMZ9QwQloWlMqfgWN8uvEzmExhyGtRvscstP16uAOMUXyNvbrcb5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="PHKs/5bS";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB782606A31D;
	Mon, 14 Dec 2026 22:50:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PHKs/5bS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EE4201F00936;
	Mon, 14 Dec 2026 22:50:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797288614;
	bh=fFzOL8pMprn/mlZ9AVXrb/SWF3Rsu7veLol1Pr+IwD8=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=PHKs/5bSC4sGfnIg/UJBgsBERLKqFGCMEbJvNj4Y9Gn+yk14weqP6+sAZE7D58BMy
	 2w1CMj0qPItEHq35AlRK8MMk6RJS4+GWrvMVpRd+uUKTepS0VXbp1fJ9kfcQ6VbsBD
	 0B4AtiJmpUkmJbXFi//jiF2+6zEnR1+wkFuOTfh6KQupr6GjhdN6rYst9BFdD11Q9h
	 fBziR0x7oyrbiwloSK8ThY1ldr1uWsii24ZAP8Pr5FixZbAhUwGO30ZByA56QNfuQ9
	 C9EG25A2xqnmjZZ5zd3JseHg1BoqoSOxo1vDzN+u/5O68cVwzz84h8c02t3MLL1Oa2
	 DZPMFU9sDLkEg==
Message-ID: <3768f127-a07c-4c20-8a3b-ab47ffde68e8@kernel.org>
Date: Mon, 14 Dec 2026 22:50:11 +0000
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
Subject: Re: [PATCH v4 0/4] soundwire: qcom: Fix teardown, clock, IRQ mask,
 and broadcast races
To: Lee Jones <lee@kernel.org>
Cc: linux-kernel@vger.kernel.org, Bard Liao
 <yung-chuan.liao@linux.intel.com>, linux-arm-msm@vger.kernel.org,
 linux-sound@vger.kernel.org,
 Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
 Srinivas Kandagatla <srini@kernel.org>, Vinod Koul <vkoul@kernel.org>
References: <20261127162402.3074271-1-lee@kernel.org>
From: Srinivas Kandagatla <srini@kernel.org>
Content-Language: en-US
In-Reply-To: <20261127162402.3074271-1-lee@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 11/27/26 4:23 PM, Lee Jones wrote:
> These issues were reported by Sashiko.
> 
> This v4 series contains the remaining four Qualcomm SoundWire fixes
> from v3, rebased onto soundwire/next now that patches 01-06 have been
> applied and multi-master support has landed.
> 
> v3 => v4:
>  - Drop patches 01-06 which have been applied to soundwire/next.
>  - Rebase the remaining four Qualcomm patches onto soundwire/next with multi-master and MMIO support.
> 
> Cc: Bard Liao <yung-chuan.liao@linux.intel.com>
> Cc: linux-arm-msm@vger.kernel.org
> Cc: linux-sound@vger.kernel.org
> Cc: Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>
> Cc: Srinivas Kandagatla <srini@kernel.org>
> Cc: Vinod Koul <vkoul@kernel.org>
> 

Thanks for the Patches Lee

Reviewed-by: Srinivas Kandagatla<srinivas.kandagatla@oss.qualcomm.com>
Tested-by: Srinivas Kandagatla<srinivas.kandagatla@oss.qualcomm.com>

--Srini
> Lee Jones (4):
>   soundwire: qcom: Disable runtime PM and avoid clock underflow in
>     qcom_swrm_remove()
>   soundwire: qcom: Check clk_prepare_enable() return value
>   soundwire: qcom: Serialise ctrl->intr_mask updates
>   soundwire: qcom: Prevent stale broadcast IRQ from completing
>     subsequent command
> 
>  drivers/soundwire/qcom.c | 88 ++++++++++++++++++++++++++++++++++------
>  1 file changed, 75 insertions(+), 13 deletions(-)
> 

