Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.81
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796268343;
	b=FwsBiUhnhE/ubrjlHn5pyGYiM4yHZnFgIJ2aUtBb6/ZVrygB1lSO8R+mu1cvdFIve3fc
	 hdpN2MW79FaWlXK5u8NKaqUUxkgD2h+NR1XzbLyXFSywf2mXRJoU/tS2i0oWB4AzDfbql
	 ktNHK0WE8EQ1V8JIOinFbiH+/lqkHOqvnY4Ba4mWhtpNEEvO+fg9LJAQqJjAF8sIWq6di
	 3FlAs5Eg5/aEIUH35+RJz275I7iHA82hYlJSW0/IMGMMs1rQ7+SldOh7goQoxA4EgQZPj
	 szql37oXsD0QiI4i8QP1C3JvDHxP8sHN1bSluOWLje4pkXuapvaBP+GRDx6fkjTJCgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796268343;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-Originating-IP:X-CM-SenderInfo;
	bh=4Ri3coFwtcBIp1R6pqlhvHCD3WLkeFOgftzfnJ6fLwg=;
	b=T6++eIIrqNmA85x6WwJ3kKMuwmdBny8TR+ZgHGLn2WMTdX0Gc9ualXOdloP6AbZ+gJbT
	 DZQ5sNdZEwA9+dSxMXoOX/zkhBDi9LyW/q+SS63efg7RRbfGPrMf4aHjEyzz/7dZhdKGc
	 PNQtvbuwzZCrJP9zGz5Y7AbpjXycJSrxiMFeN5+p10606xLpxb4qSe4wJTMfPPkzt60aJ
	 BzjS+6Zgf4RLg/+E9Ej9dAVwfJZZmJNjNo1wp7BfxEWttPLaODDLuxJA+tawHwYQZKBMx
	 sS30LQiEznMB8SWzJomRn0U/xDGR6ntVzALWcz/Xh1bgwZO1bvBqJDWt1VFfbgrCbpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iscas.ac.cn;
	spf=pass smtp.mailfrom=iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.81
Received: from cstnet.cn (smtp81.cstnet.cn [159.226.251.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E600606A336;
	Thu,  3 Dec 2026 03:25:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E600606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iscas.ac.cn
Received: from localhost.localdomain (unknown [111.196.243.141])
	by APP-03 (Coremail) with SMTP id rQCowADn75Aw4RBrGnxFAg--.30597S2;
	Thu, 03 Dec 2026 11:25:36 +0800 (CST)
From: Pengpeng Hou <pengpeng@iscas.ac.cn>
To: Mark Brown <broonie@kernel.org>
Cc: Pengpeng Hou <pengpeng@iscas.ac.cn>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Michael Zhang <zhangyi@everest-semi.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH] ASoC: es8375: make register initialization fallible
Date: Thu,  3 Dec 2026 11:25:34 +0800
Message-ID: <20261203032534.54081-1-pengpeng@iscas.ac.cn>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <179304098165.199157.6116389885063650222.b4-review@b4>
References: <20260830141243.31984-1-pengpeng@iscas.ac.cn> <179304098165.199157.6116389885063650222.b4-review@b4>
Content-Type: text/plain; charset="utf-8"
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:rQCowADn75Aw4RBrGnxFAg--.30597S2
X-Coremail-Antispam: 1UD129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UjIYCTnIWjp_UUUY37AC8VAFwI0_Gr0_Xr1l1xkIjI8I6I8E
	6xAIw20EY4v20xvaj40_Wr0E3s1l1IIY67AEw4v_Jr0_Jr4l8cAvFVAK0II2c7xJM28Cjx
	kF64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVW5JVW7JwA2z4x0Y4vE2Ix0cI8I
	cVCY1x0267AKxVW8Jr0_Cr1UM28EF7xvwVC2z280aVAFwI0_Gr1j6F4UJwA2z4x0Y4vEx4
	A2jsIEc7CjxVAFwI0_GcCE3s1le2I262IYc4CY6c8Ij28IcVAaY2xG8wAqx4xG64xvF2IE
	w4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jw0_WrylYx0Ex4A2jsIE14v26r4j6F4UMc
	vjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvY0x0EwIxGrwACjI8F5VA0II8E6IAqYI8I648v
	4I1l42xK82IYc2Ij64vIr41l4c8EcI0Ec7CjxVAaw2AFwI0_JF0_Jw1l4I8I3I0E4IkC6x
	0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2
	zVAF1VAY17CE14v26r1q6r43MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Gr0_Xr
	1lIxAIcVC0I7IYx2IY6xkF7I0E14v26r4UJVWxJr1lIxAIcVCF04k26cxKx2IYs7xG6r1j
	6r1xMIIF0xvEx4A2jsIE14v26r4j6F4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr1j6F4UJb
	IYCTnIWIevJa73UjIFyTuYvjfU5nmRUUUUU
X-CM-SenderInfo: pshqw1xhqjqxpvfd2hldfou0/

Hi Mark,

I agree. The STANDBY transition drops the MCLK reference if its
register write succeeds.
Adding a disable in the initialization error path assumes that a later
transition won't drop the same reference, which my RFC doesn't
establish. Whether the later register write fails as well isn't a
valid ownership rule.

Please disregard that unwind as proposed. I'd separate reporting the
register error from any change to clock ownership and keep a single
matching disable for each successful enable.

Thanks,
Pengpeng

