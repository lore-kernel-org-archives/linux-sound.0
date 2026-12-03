Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.81
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796267698;
	b=RR6RW+GlsQo6rOVLvRs1GDkg7rha8y42MpwLfS4dxabiTiI7pjTSiTmWNbkPFP55H64h
	 naYQwQNrFIIYNx116DcVasHp5YkIiz4NDnGfdwiZmUrJypvcR9cuGHk6HyjBRozoejyp/
	 kOYMaHgA3f0dMPLTUutx7n/jbHdIX3MIPDnfm8dK1dcJ6x3ggxBgWFQ+d/gtym7laJQSn
	 Zk6qdwT3GEc3rYyWY0RfdDp7w3NYPnBIFhU12+3qEn3kiTNGF/deoKUgXokP0Sjzi+6aU
	 FXOoLfyyMHdp86kR9z6LD/UpLyFW9dMdXRO4jWUkyzplGdQdAQ9xMSlxhN6RgChUMDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796267698;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-Originating-IP:X-CM-SenderInfo;
	bh=mF6hsJHbOn7A5y81c6nSrj7rkUaq/t8qdGrjrsmBvWM=;
	b=z83IRtcLUidHoelSM++IZF8TgA42nGrtOcHmkpoNmJMxzDEaZ1UFlDGYWdKJ6opw+93f
	 dEOZbHVXe4LA6xm7LWIbwUcgDnuNiBcg4BoFvmcEYepvQdjEVcBh8ZKYyh+WykNw5Wdbh
	 Bve2WLdggUe/eWt3PzgBv7Kx1ufewJP50p4hcBNUmjaPIwbAS64sd+G0HRn1RjO2kgCiS
	 ppJ8BOeWQjyEwo9IaMoPcEBH0mWqpk6CLk0m1zWQbb0fY1Ej49gtfkjP6Ivnw0LYqlf+S
	 zMuXMsZF3G4Q8cIm/9vy5eLvJW1vjSAAHFZJWwuMxknF4V+tsVc0Qk1T1ZxsI/6RKqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iscas.ac.cn;
	spf=pass smtp.mailfrom=iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.81
Received: from cstnet.cn (smtp81.cstnet.cn [159.226.251.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FC28606A322;
	Thu,  3 Dec 2026 03:14:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FC28606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iscas.ac.cn
Received: from localhost.localdomain (unknown [111.196.243.141])
	by APP-03 (Coremail) with SMTP id rQCowADH0JGo3hBroVlFAg--.30130S2;
	Thu, 03 Dec 2026 11:14:48 +0800 (CST)
From: Pengpeng Hou <pengpeng@iscas.ac.cn>
To: "Mukunda,Vijendar" <vijendar.mukunda@amd.com>
Cc: Pengpeng Hou <pengpeng@iscas.ac.cn>,
	Vinod Koul <vkoul@kernel.org>,
	Bard Liao <yung-chuan.liao@linux.intel.com>,
	Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
	Mastan Katragadda <Mastan.Katragadda@amd.com>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	"Dommati, Sunil-kumar" <Sunil-kumar.Dommati@amd.com>,
	Venkata prasad Potturu <venkataprasad.potturu@amd.com>
Subject: Re: [RFC PATCH] soundwire: amd: report clock-stop exit failures
Date: Thu,  3 Dec 2026 11:14:46 +0800
Message-ID: <20261203031446.48659-1-pengpeng@iscas.ac.cn>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <fbaae15c-f3f7-4125-96aa-41b6bb4f174b@amd.com>
References: <20260623140315.78919-1-pengpeng@iscas.ac.cn> <fbaae15c-f3f7-4125-96aa-41b6bb4f174b@amd.com>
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
X-CM-TRANSID:rQCowADH0JGo3hBroVlFAg--.30130S2
X-Coremail-Antispam: 1UD129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UjIYCTnIWjp_UUUYQ7AC8VAFwI0_Gr0_Xr1l1xkIjI8I6I8E
	6xAIw20EY4v20xvaj40_Wr0E3s1l1IIY67AEw4v_Jr0_Jr4l8cAvFVAK0II2c7xJM28Cjx
	kF64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVW5JVW7JwA2z4x0Y4vE2Ix0cI8I
	cVCY1x0267AKxVWxJVW8Jr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwVC2z2
	80aVCY1x0267AKxVWxJr0_GcWle2I262IYc4CY6c8Ij28IcVAaY2xG8wAqx4xG64xvF2IE
	w4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jrv_JF1lYx0Ex4A2jsIE14v26r1j6r4UMc
	vjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvY0x0EwIxGrwACjI8F5VA0II8E6IAqYI8I648v
	4I1lFIxGxcIEc7CjxVA2Y2ka0xkIwI1l42xK82IYc2Ij64vIr41l4c8EcI0Ec7CjxVAaw2
	AFwI0_Jw0_GFyl4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC2
	0s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r1q6r43MIIYrxkI7VAKI48JMI
	IF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r4j6F4UMIIF
	0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87
	Iv6xkF7I0E14v26r4j6r4UJbIYCTnIWIevJa73UjIFyTuYvjfUouWlDUUUU
X-CM-SenderInfo: pshqw1xhqjqxpvfd2hldfou0/

Hi Vijendar,

That explains why making the timeout fatal would be a regression on
ACP6.3/7.x. I'll drop that part of the RFC. The helper already logs
when the clock remains stopped; another generic timeout message would
not change the recovery behavior.

The separate state issue is that clk_stopped is cleared even if
sdw_bus_exit_clk_stop() returns an error. I would keep the PM return
policy unchanged and address that flag only in a change that also
defines when the bus can safely retry or recover.

Thanks,
Pengpeng

