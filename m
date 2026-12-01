Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=207.46.229.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796179428;
	b=3fkp9RKcRd+Ut8iHL6yph5QWVFe0RebwRp2h13iz2jRBiPdgfi8zO4ctakWM4eAVRJ4D
	 fQfgMTXbmynePdUmzf8sOMD/CTrLt8zTEJz66oAfeQ+a6fU4jqGQgNrNRiWMixEbsIS0y
	 mXCVoL0rqEaMI3gaFtjjAlOBgTfCXYCPUB8RhLGXbMKRlcqbM8FyccNd2mI28LwBW0iRS
	 fQl2JS76fBMzokP9jw4MZLymgrdrSKpDWUlnBe7uPtbXWbVvhXBNdnJ8wxoDpkxfySZl/
	 rpH2D3m5/+39B+ZcEUzXPZzR4x5HcZ1itjlKgYgYazvPOmsoG2/IY6CTvNg1ZhG2Iog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796179428;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=stxTdHMGsrTUNbuNgufoDgwe/7QcwIwJEHw0CdfDOHE=;
	b=iSKo/uVle/A9ywjlN0VsacfDgEVo+DabDAELXsCSeUK3j+DDMzEvedt27+EgZUPy9Txi
	 DcHSF3pACmuALiVAS8o7fww2tFbBhms88MbDfHc6UeQmrnOxfJrHfSWu3HIxN6RXaBhe6
	 OfeHB3CHBa6RbrpFiwn6w2K5XkNgIyyeSqIaTT7tBryuFMTJkj+JnfxhIFaf/QEsh7lop
	 2VFKFKQ/QHXOvno8z/c/VXqSXEj53eeREE3uVrfVntY+dbET2au/PJLUXdWhB1RkFuSvA
	 EbsJwkIbHtaiWHFVDgaKmOyC7PVGKqI8Fg+pcaTOHD9O8NSpbLEbblYmjR/4j+0Yd9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=hust.edu.cn;
	spf=pass smtp.mailfrom=hust.edu.cn;
	arc=none smtp.remote-ip=207.46.229.174
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net [207.46.229.174])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C681C606A31A;
	Wed,  2 Dec 2026 02:43:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C681C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=hust.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hust.edu.cn
Received: from hust.edu.cn (unknown [172.16.0.50])
	by app1 (Coremail) with UTF8SMTP id IAEQrMCm6svfhQ9rFD04AA--.7434S2;
	Wed, 02 Dec 2026 10:43:43 +0800 (CST)
Received: from [222.20.126.109] (unknown [222.20.126.109])
	by gateway (Coremail) with SMTP id _____wDHsDbLhQ9rC2yMAA--.21218S4;
	Wed, 02 Dec 2026 10:43:36 +0800 (CST)
From: Hanxiang Xu <xuhx@hust.edu.cn>
To: Cezary Rojewski <cezary.rojewski@intel.com>, Liam Girdwood <liam.r.girdwood@linux.intel.com>, Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>
Cc: Mark Brown <broonie@kernel.org>, Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH] ASoC: intel: atom: SST: log the byte-stream message header
  before handing it to the dispatch queue (uaf read of struct ipc_post)
Date: Wed, 02 Dec 2026 02:18:39 +0800
Message-ID: <20261202021839.1-1-xuhx@hust.edu.cn>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:IAEQrMCm6svfhQ9rFD04AA--.7434S2
Authentication-Results: app1; spf=neutral smtp.mail=xuhx@hust.edu.cn;
X-Coremail-Antispam: 1UD129KBjvJXoW7WFy8Aw1UXF47Kr4kXF1kKrg_yoW8XF43p3
	yrKa1akrZxJF4Fva4UWa1IqF18Aa1rAay3CrWUW3ySvr1Yqr4FqF92yFWDKa4rur43Wr40
	qrWqq3yrGryrJrDanT9S1TB71UUUUjJqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUdYb7Iv0xC_Kw4lb4IE77IF4wAFc2x0x2IEx4CE42xK8VAvwI8I
	cIk0rVWrJVCq3wA2jI8I6cxK6x804I0_JFv_Gryl8cAvFVAK0II2c7xJM28CjxkF64kEwV
	A0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVWDJVCq3wA2z4x0Y4vE2Ix0cI8IcVCY1x02
	67AKxVW8Jr0_Cr1UM28EF7xvwVC2z280aVAFwI0_GcCE3s1l84ACjcxK6I8E87Iv6xkF7I
	0E14v26rxl6s0DM2kKe7AKxVWUAVWUtwAS0I0E0xvYzxvE52x082IY62kv0487Mc804VCY
	07AIYIkI8VC2zVCFFI0UMc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VACjcxG62k0Y48FwI
	0_Gr1j6F4UJwAv7VCjz48v1sIEY20_GFW3Jr1UJwAv7VCY1x0262k0Y48FwI0_Gr1j6F4U
	JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41lc7CjxVAaw2AFwI0_Jw0_GFylc7
	CjxVAKzI0EY4vE52x082I5MxkIecxEwVCm-wCF04k20xvY0x0EwIxGrwCF04k20xvE74AG
	Y7Cv6cx26r4fZr1UJr1l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1l4IxYO2xFxVAFwI0_JF0_Jw
	1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE
	14v26r1q6r43MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Xr0_Ar1lIxAIcVC0I7
	IYx2IY6xkF7I0E14v26r4j6F4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E
	87Iv67AKxVW8JVWxJwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r4UJbIYCTnIWIevJa73Uj
	IFyTuYvjxU9-J5DUUUU
X-CM-SenderInfo: bgsqjkayqyjmo6kx23oohg3hdfq/

sst_send_byte_stream_mrfld() hands its struct ipc_post to the
dispatch queue with sst_add_to_dispatch_list_and_post() and then keeps
dereferencing the local msg pointer in a dev_dbg().  Ownership was
transferred at hand-off: sst_post_message_mrfld() kfree()s the message
it dequeues before returning, so with dynamic debug enabled for this
callsite every byte-control/mixer parameter write to the SST DSP is a
use-after-free read of the freed header; with the IPCX register busy
the free happens from the done-interrupt workqueue instead, racing
the read.  sst_prepare_and_post_msg() logs the same header before
posting - this callsite is the odd one out.

Log the header before the hand-off and never touch msg after
sst_add_to_dispatch_list_and_post().

Cc: <stable@vger.kernel.org>
Signed-off-by: Hanxiang Xu <xuhx@hust.edu.cn>
---

 1 file changed, 1 insertions(+), 1 deletions(-)

diff --git a/sound/soc/intel/atom/sst/sst_stream.c b/sound/soc/intel/atom/sst/sst_stream.c
index 288221d..1bc0147 100644
--- a/sound/soc/intel/atom/sst/sst_stream.c
+++ b/sound/soc/intel/atom/sst/sst_stream.c
@@ -200,9 +200,9 @@
 		}
 	}
 
-	sst_add_to_dispatch_list_and_post(sst_drv_ctx, msg);
 	dev_dbg(sst_drv_ctx->dev, "msg->mrfld_header.p.header_low_payload:%d",
 			msg->mrfld_header.p.header_low_payload);
+	sst_add_to_dispatch_list_and_post(sst_drv_ctx, msg);
 
 	if (bytes_block) {
 		ret = sst_wait_timeout(sst_drv_ctx, block);
-- 
2.43.0

