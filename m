Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796171588;
	b=3yfQ8Y4+pV5WBZ+PE9hMN8zT0nakQDedvTANNOip4FqQJJfUkSwvkp3NWMv+CXNqdHfT
	 i5FFi+Tu5daF8hcbG9JNJO2Ik8rDHvo4ZNqWOh1RijUPN4pKf2TfthNMc7SbvoHz4Q1cc
	 PT+sixaa5bi2rZhhjTrM+A+NwhrB3hAaXDSsmHy5tU9SmSIUoKiVGYMWF4l+ZmWbhO5qo
	 1z2VRxbrn+BZxseAiBMqzGbpB9sd6iZnhQloCULppWxh5wa+xRmJ2vCgSRoCqxpX30XI0
	 iixo10DDAOlMyNasDvv5ItonHjjslW/beFL4Vur9YRhyou+PpBlhMX/s9dvetzSl0ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796171588;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=bl3AyTG4SMK+B+WXuDr8FHk7LiCDND6hwA31tG2fYVE=;
	b=LQJ/vp6TMmeqAYLEQXjFi4ydaXIlOy5vXyQdsSOp1GXy3F8GfHuOpvwbOl/YSf+hAXig
	 nD/JkdGqHRPkICvCPT8t4Hs0Gqof/mrHpz9vbmosojpJtr50yRiBzkDtbnmmhJ9PA4nd7
	 1eeG5uzxscgoyEy1QKHLtbvDjqjcqi3aOaRkKFbxXNJnm+eqB3zuUqWowm9GSjoaHLw0O
	 a27oK/B4Zq6cPEQYS8i4dL0o6+fGc3jSbo4524HhvWoTXr+znI+bITv40A5qwPJ5oWiAT
	 N+NJ+jrmDrttamEz6NewLjy/LTwqnQwCCmQhcBHu3DPp2tnr6qS44Cc186TQdSw6X2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ustc.edu.cn;
	spf=pass smtp.mailfrom=mail.ustc.edu.cn;
	dkim=pass header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=JCoXyVBT;
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BA2F3606A320;
	Wed,  2 Dec 2026 00:33:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA2F3606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=JCoXyVBT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:In-Reply-To:References:Content-Type:
	Content-Transfer-Encoding:MIME-Version; bh=bl3AyTG4SMK+B+WXuDr8F
	Hk7LiCDND6hwA31tG2fYVE=; b=JCoXyVBTDttFNuINyO8B4d1w6BUic+ij3cY5w
	VS3SHPHrY+uL6QD2Ca+JWQjNahNVkO3FgLSls3I411tWbBBB2joa7R/BzSHaBq4U
	UUZF73NNkwRbxyPYp9JhOl0/ToYMKENiVHELvIopT2Ro2sR7Df3GfGgFuA2Sjo8N
	uygeV4=
Received: from [127.0.1.1] (unknown [114.214.184.233])
	by mailimap2024 (Coremail) with SMTP id 3pYKCgDHOi89Zw9rYX0ZAQ--.1905S2;
	Wed, 02 Dec 2026 08:33:01 +0800 (CST)
From: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
To: Mark Brown <broonie@kernel.org>
Cc: Srinivas Kandagatla <srini@kernel.org>,
 Liam Girdwood <lgirdwood@gmail.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
 linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 3/3] dt-bindings: sound: qcom,sm8250: document widgets
Date: Wed, 02 Dec 2026 08:33:01 +0800
Message-ID: <179617158100.1340974.3877267448879700615@mail.ustc.edu.cn>
In-Reply-To: <a5939937-5e59-4541-bebd-a3e0bc568365@sirena.org.uk>
References: <20261201120404.2467804-1-xiaqinghuan@mail.ustc.edu.cn> 
 <a5939937-5e59-4541-bebd-a3e0bc568365@sirena.org.uk>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:3pYKCgDHOi89Zw9rYX0ZAQ--.1905S2
X-Coremail-Antispam: 1UD129KBjvdXoW7GF13GFWkAw1rur4UGr1DGFg_yoWkCFcEg3
	ykWw1DCw1kXrW3KFsakF4SqryYq3y0v34xAas0qFnrA3sxZF4fXFZxKryfAwnrK3yxZF9r
	KF95XanF9w129jkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUIcSsGvfJTRUUUbVkYjsxI4VW3JwAYFVCjjxCrM7AC8VAFwI0_Gr0_Xr1l1xkIjI8I
	6I8E6xAIw20EY4v20xvaj40_Wr0E3s1l1IIY67AEw4v_Jr0_Jr4l8cAvFVAK0II2c7xJM2
	8CjxkF64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVW5JVW7JwA2z4x0Y4vE2Ix0
	cI8IcVCY1x0267AKxVW8Jr0_Cr1UM28EF7xvwVC2z280aVAFwI0_Gr1j6F4UJwA2z4x0Y4
	vEx4A2jsIEc7CjxVAFwI0_Cr1j6rxdM2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVAC
	Y4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1Y6r17McIj6I8E87Iv67AKxVWUJV
	W8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41lFIxGxcIEc7CjxVA2Y2ka0xkI
	wI1lc7CjxVAaw2AFwI0_Jw0_GFyl42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr
	0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY
	17CE14v26r1q6r43MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_JFI_Gr1lIxAIcV
	C0I7IYx2IY6xkF7I0E14v26F4j6r4UJwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAI
	cVC2z280aVAFwI0_Jr0_Gr1lIxAIcVC2z280aVCY1x0267AKxVW8JVW8JrUvcSsGvfC2Kf
	nxnUUI43ZEXa7IU8VnmtUUUUU==
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiAREJB2sPWKIDYAAKsp

Hello Mark,

You are right, and the confusion was mine.  I sent three unrelated
binding patches (pci, leds, sound) as three separate mails, but left the
"n/3" numbering on them and never sent a cover letter, so from your side
there was a series with a missing head and no visible dependency
information.  Sorry about that.

The three have no interdependency: they touch separate subsystems, no
patch touches the same file, and each one stands on its own.

This patch is now sent again as a standalone [PATCH] with its own full
recipient list:
https://lore.kernel.org/all/20261202003154.1321334-1-xiaqinghuan@mail.ustc.edu.cn/

The content is unchanged from the patch you replied to: the Qualcomm
sound card common parser reads "widgets" at
sound/soc/qcom/common.c:198 (snd_soc_of_parse_audio_simple_widgets()),
qcom,apq8016-sbc-sndcard.yaml already documents the property, and
qcom,sm8250.yaml does not.

Disclosure: this reply was prepared with the help of an LLM coding
assistant; the author re-checked the facts above against a pristine
upstream tree and takes responsibility for the content.

Best regards,
Qianhui Xu

