Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.108.3.74
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798427252;
	b=qI9c4rSRUxLPPoXtoDfoRPD7dHT9aBhlzYJsOVZRclSVOL5aXejtCfxWT119NGJM0tvN
	 gC7wQEC6AFW5WQK1fHottMCI3yxBRybaOGkmNCgxnWzGYnR+QTuK+wlAYt/erckR71JnV
	 bRpE0tFTj3FdZqZ8aMCr/2rrdU5h8DzGbNnpyZ25u0H6+c20qq0C3fnyVwW9Mo/Inoldx
	 l1HjuewaMrSHq6f3UGvGbMF8DBGbX2CeVKlPo+RwoJDD1WO7AO1FZh/DU4LBFl690toyj
	 myawyahLwU3asO686eeA2mrubbPyaWKAUBkW+rUGhWTxBgxYwR9RnNktv0QXyuhh3RQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798427252;
	h=DMARC-Filter:Received:X-Sender:X-Auth-ID:X-SMAIL-MID:X-SMAIL-UIID:
	 From:To:Cc:References:In-Reply-To:Subject:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer:
	 Thread-Index:Content-Language;
	bh=q3VRmQD0KAmdeIO5Uy2EmOOjnW95E0KAtLvJQCnxmUY=;
	b=yaLS82zx5KX98BslZlR64fEz+Ps14ijcjSHzrjiRQIlpbvWZLmW7tgR0Xf1B/9qh7P9t
	 uAnUl1XKM5Z6HzfKd1dW9EfSobuUCvvxKI6SzZIVDniBWXZpATFxkpJ4HlZjwv412qpHQ
	 uN1ztNQZUTqq3JLMg/SYuTR7U1e+cYZjH9OymZ3vRpQBfAhwRfR9EyoAgjhAEznOyVqBz
	 qsUIq187auEUKax7k17x8fzpAI1cccVcQtkKIYAV69XFPW0hymvVVikr/G2GUqqPuPPln
	 vA2JzD05+U2P8YZZP/cnqL1U68RacIKLCG2lLUiX+Un3r95wMZWHDTZ4e8bJcavjtew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=everest-semi.com;
	spf=pass smtp.mailfrom=everest-semi.com;
	arc=none smtp.remote-ip=202.108.3.74
Received: from r3-74.sinamail.sina.com.cn (r3-74.sinamail.sina.com.cn [202.108.3.74])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5EAA606A682
	for <linux-sound@vger.kernel.org>; Mon, 28 Dec 2026 03:07:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5EAA606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=everest-semi.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=everest-semi.com
Received: from unknown (HELO DESKTOPQJC4P40)([58.38.107.94])
	by sina.net (10.54.253.37) with ESMTP
	id 6B31D269000034A4; Mon, 28 Dec 2026 11:07:21 +0800 (CST)
X-Sender: zhangyi@everest-semi.com
X-Auth-ID: zhangyi@everest-semi.com
Authentication-Results: sina.net;
	 spf=none smtp.mailfrom=zhangyi@everest-semi.com;
	 dkim=none header.i=none;
	 dmarc=none action=none header.from=zhangyi@everest-semi.com
X-SMAIL-MID: B0CD3AFA952A4C999AD7AAE5F18D11CA
X-SMAIL-UIID: B0CD3AFA952A4C999AD7AAE5F18D11CA-20261228-110721
From: <zhangyi@everest-semi.com>
To: <alex092lap@gmail.com>,
	<broonie@kernel.org>
Cc: <lgirdwood@gmail.com>,
	<perex@perex.cz>,
	<tiwai@suse.com>,
	<linux-sound@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>
References: <20261227152631.2812750-1-alex092lap@gmail.com> <20261227152631.2812750-2-alex092lap@gmail.com>
In-Reply-To: <20261227152631.2812750-2-alex092lap@gmail.com>
Subject: =?gb2312?B?u9i4tDogW1BBVENIIDEvM10gQVNvQzogY29kZWNzOiBFUzgzODk6IA==?=
	=?gb2312?B?a2VlcCB0aGUgcGluIHB1bGxzIG9uIHBvd2VyLWRvd24=?=
Date: Mon, 28 Dec 2026 11:07:22 +0800
Message-ID: <03d601dd9678$8f217780$ad646680$@everest-semi.com>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain;
	charset="gb2312"
Content-Transfer-Encoding: 7bit
X-Mailer: Microsoft Outlook 16.0
Thread-Index: AQFOrS5NSlTKEcg8RALs9pZEFKW+ewGFtKAjuINnOKA=
Content-Language: zh-cn

> The last write of es8389_remove() and es8389_i2c_shutdown() clears
> ES8389_PULL_DOWN. On the Orange Pi 4 Pro the codec stops answering at I2C
> address 0x10 right after it, and its chip ID (0x83 0x89 0x01) reads back
> from address 0x12 instead. The address pin probably depends on the
internal
> pull. The next probe then gets no answer, until power is removed.
> 
> Leave the register alone. The codec still answers after all the other
> power-down writes.
> 
> Found and fixed with an AI coding assistant (Claude). Tested on an
> Orange Pi 4 Pro (Allwinner A733) running a 7.4 kernel with out-of-tree
> board support, over repeated module loads and unloads, a warm reboot and
> two cold starts.

Regarding the I2C address responses of 0x10 and 0x12, this has nothing to do
with ES8389_PULL_DOWN,
and we do not recommend modifying it in this way;
the cause of the address error is that ES8389_RESET is set to 0x7E in
es8389_init.

The address error is caused by ES8389_RESET being set to 0x7E in the
es8389_init function. 
We recommend two solutions to this issue: 1. Keep your ASDOUT at a low level
during resume. 
2. In es8389_init, use the register status to determine whether to execute
the subsequent code.

I can provide you with the test code, and then I'll provide a patch to fix
this issue.

