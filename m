Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.81
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797837733;
	b=gUPZIilaw4iR4PfeAwL+tZOIyE5c9uFtna/kf2fMjgiXtrFMBBIXoYR9GV2nPNzDot6C
	 eVL/OGvmFfHWaZ4ZWuMJ3i/HdgksBli2v2KDbBh3GQ8gRGLUmA/07IgS3IKEcarG+r89f
	 sZDuT5/G1axwi1Q2xPcP/fMUEku00uulmIlsIdzD3+HLizd/yT9pfOO9RVE/UthSdnV89
	 eYUKIZaHLWRMSUZZsGzrh/LhSH9kb4r/jaogPH0iuU9nCf5/RBz6RleNBvLAo8i6HzmRT
	 LgNwmpLi6S+k6NRnrxEf5/BKWA4m1c+5JG3Dcp70vyLk3CuKM6J900Fgx8LM5d4VTxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797837733;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=K7zSY0vELfISKCYdmEn56iXcqKPUBE4XXK/JQ5UkkK0=;
	b=QXODazNTLsz1BbBrfa1ypAXP01r9s85z6QvvD7T2ntZc9gwkFOUq94cgat+8QuRho6Jr
	 xLVBSYOdRjCIxx9NxNP7EfGbs8vcHl4uOIbRxC6jxLcbVFO6dWpItOpsX1RtMq/Lz/VJM
	 c9FHhNxozguQGOSTMGwxzRPmdTf/bf04Uy22GcwDqkUD9ENHACW7n6WnPhb1x4u7dbS4a
	 UwuO21BhzM04kTAVq5ObIlDxRk1VJb0M2aNsCYr8gNctZopknUSlt+JRozjml1OlA3RMV
	 i6XIHcm0AN9nE6mNCBxRHyQb5IBtzZ7Aq7pXNob+lqRejGmLxq0zjp5++zvYpn2XBUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=otcaix.iscas.ac.cn;
	spf=pass smtp.mailfrom=otcaix.iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.81
Received: from cstnet.cn (smtp81.cstnet.cn [159.226.251.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 914B2606A31A
	for <linux-sound@vger.kernel.org>; Mon, 21 Dec 2026 07:22:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 914B2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=otcaix.iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=otcaix.iscas.ac.cn
Received: from [127.0.1.1] (unknown [124.16.137.194])
	by APP-03 (Coremail) with SMTP id rQCowABHmGOD0yhreYOPAA--.14010S14;
	Mon, 21 Dec 2026 15:22:10 +0800 (CST)
From: wangyang <wangyang25@otcaix.iscas.ac.cn>
To: Herve Codina <herve.codina@bootlin.com>
Cc: linux-sound@vger.kernel.org
Subject: [BUG] ASoC: peb2466: spi_tx_buf/spi_rx_buf lack ARCH_DMA_MINALIGN
 cacheline isolation
Date: Mon, 21 Dec 2026 07:21:39 -0000
Message-ID: <179783769964.7822.6209296583843049421@otcaix.iscas.ac.cn>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:rQCowABHmGOD0yhreYOPAA--.14010S14
X-Coremail-Antispam: 1UD129KBjvJXoW7WrW3Kr4rCw4rKry8Zw47urg_yoW8XFWDpa
	yvkFsrJay7G34DCw17Jr4UZFWag3Z3ua43G3y8tw15KF10vr1rZF1jkF45ZF45CF1Skrsx
	ur47t3yxZ3WrCw7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUPmb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26rWj6s0DM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
	8067AKxVWUAVCq3wA2048vs2IY020Ec7CjxVAFwI0_Xr0E3s1l8cAvFVAK0II2c7xJM28C
	jxkF64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVW8JVW5JwA2z4x0Y4vE2Ix0cI
	8IcVCY1x0267AKxVW8JVWxJwA2z4x0Y4vEx4A2jsIE14v26r4UJVWxJr1l84ACjcxK6I8E
	87Iv6xkF7I0E14v26r4UJVWxJr1lnxkEFVAIw20F6cxK64vIFxWle2I262IYc4CY6c8Ij2
	8IcVAaY2xG8wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_JrI_Jryl
	Yx0Ex4A2jsIE14v26F4j6r4UJwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41lc2
	xSY4AK67AK6r4xMxAIw28IcxkI7VAKI48JMxC20s026xCaFVCjc4AY6r1j6r4UMI8I3I0E
	5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVWUXV
	WUAwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r4j6ryUMIIF0xvE2Ix0cI8IcVCY
	1x0267AKxVW8JVWxJwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI
	0_Gr1j6F4UJwCI42IY6I8E87Iv6xkF7I0E14v26r4UJVWxJrUvcSsGvfC2KfnxnUUI43ZE
	Xa7IU5x8n3UUUUU==
X-CM-SenderInfo: 5zdqw5xdqjjk46rwut1l0ox2xfdvhtffof0/

Align `spi_tx_buf`, `spi_rx_buf`, and adjacent non-DMA fields to `ARCH_DMA_MINALIGN` boundaries in `struct peb2466` (`sound/soc/codecs/peb2466.c`).

Affected Location:
- Repository: `https://github.com/torvalds/linux` (`linux-v7.3-rc7`)
- File: `sound/soc/codecs/peb2466.c:43`

```c
};

struct peb2466 {
	struct spi_device *spi;
	struct clk *mclk;
	struct gpio_desc *reset_gpio;
	u8 spi_tx_buf[2 + 8]; /* Cannot use stack area for SPI (dma-safe memory) */
	u8 spi_rx_buf[2 + 8]; /* Cannot use stack area for SPI (dma-safe memory) */
	struct regmap *regmap;
	struct {
		struct peb2466_lookup ax_lookup;
		struct peb2466_lookup ar_lookup;
		struct peb2466_lkup_ctrl ax_lkup_ctrl;
```

Analysis:
SPI DMA buffer cacheline-sharing defect in `sound/soc/codecs/peb2466.c:43` (`struct peb2466`).

Verification:
LP64 struct offset verification (`gcc -O2`) on representative layouts confirms DMA buffers share the same 64-byte cacheline with each other and adjacent driver state (`tle62x0_state`: `nr_gpio=40, tx_buff=48, rx_buff=52`; `snd_at73c213`: `wbuffer=64, rbuffer=66, lock=88`). Full kernel driver builds were not run.

Note: Verified struct layout still lacks cacheline/DMA alignment on `torvalds/linux` master. Because SPI DMA buffer isolation changes struct layout and requires Kbuild/driver-owner confirmation (no full kernel build or hardware test was run locally), this is reported as a bug report rather than an untested patch.

--
wangyang
wangyang25@otcaix.iscas.ac.cn

