Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.164.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798491104;
	b=Nxj/yLqsUGsAkn6i3RrGv1UncJs8ucUzkCKnk7QG4OgFmERPaTT1RDxQlWsQOVolUaId
	 Yw299c0vLx0fEFnudqxD3wvHST/I/BoytXsqgZkQqSpYaMpDkVSdqOevOm+6btZOzTF1g
	 F9wXrNOSLsLivdqQR3+6D/HaLKRqjNTRB2COExnRWjO1CiHTJhaFsuzLJDvE9P9On+46A
	 8SW5O0aV+PaGBE9ArfcbLprBcnFHgc2lixBoKBPiXL0NmmXsjyTmRITNykBKFHD0I14Yq
	 C/PRbOIudLKTRmLV5X+UO2V699ZxXK2TIqcrucPB2uUYCDw16y80WI7XZVuOCEzaaew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798491104;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=J9XM8TLJx0C370MtpOWSxW9vLqpbrE2IUCl4Pn83Z88=;
	b=bpIG+M72pc0Fwjyj6HhijPSIha6zpULIsbGxUZA09m1WMqPnNdsFq27bxxZzVklJdFK+
	 0/6HzjUgAaw7gb2CJxy6GeEi/685NKEsSXCjVf2ODoOvd7iZxbYO6WrF092LbphQGa+Ku
	 vRsnkIOYVpP2L5imfcrq8pcrglUfEAmsolhGvGaKtnGc/rFMHRk/1yi6P1/rdANRovfxu
	 sFeig9HdvsM9QqmE8fX9rsRMirnkSm8HwROyb4sXWhncjYevuh/APg62ui43754tyJgri
	 1AW92vjiqBhbfPj7EZL/zVLj7Ki+ajMYCw8HYdv9tekM14MTC1efEyyNJe8Ecwspdtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mails.tsinghua.edu.cn;
	spf=pass smtp.mailfrom=mails.tsinghua.edu.cn;
	dkim=pass header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=m3PKDKfj;
	arc=none smtp.remote-ip=162.243.164.118
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 54DEB606A31F;
	Mon, 28 Dec 2026 20:51:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54DEB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=m3PKDKfj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mails.tsinghua.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:
	Date:Message-ID:MIME-Version:Content-Transfer-Encoding; bh=J9XM8
	TLJx0C370MtpOWSxW9vLqpbrE2IUCl4Pn83Z88=; b=m3PKDKfjRUsGZZ5RhjiY7
	d0UNtadoqjJ35zr795OthvwM9eIDGLp/w8w5DBFIr0Au7oBm+H8EqwE0nkjSPV7x
	NPlQ3LvBPiioLZXjsBLEKlyXWOmivnV++AIaAFxNjSmkFyoyIVgzfpmwujIK8mMH
	B9N2PmEZPykcWRLPd+T7vE=
Received: from localhost.localdomain (unknown [59.66.217.214])
	by web4 (Coremail) with UTF8SMTPA id ywQGZQC3iDzWyzJr_D1EAA--.33222S2;
	Tue, 29 Dec 2026 04:51:35 +0800 (CST)
From: Pei Wang <wang-p23@mails.tsinghua.edu.cn>
To: Srinivas Kandagatla <srini@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>
Cc: Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] ASoC: codecs: wcd-mbhc-v2: Cancel plug detect work outside mbhc->lock
Date: Tue, 29 Dec 2026 04:51:19 +0800
Message-ID: <20261228205119.69504-1-wang-p23@mails.tsinghua.edu.cn>
X-Mailer: git-send-email 2.54.0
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
X-CM-TRANSID:ywQGZQC3iDzWyzJr_D1EAA--.33222S2
X-Coremail-Antispam: 1UD129KBjvJXoWxJr13Gw48tFWDuF1fZFyrWFg_yoW8GFWxpw
	sxX34qyay8Ary0vrn0vFyDGay8Crs5u3s8CFW8Ga9xtwn3GF1UX3y8GF1q9F1UArZ7WF9I
	9r4qvry5CF1rA3JanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9qb7Iv0xC_Cr1lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_JFI_Gr1l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwV
	C2z280aVCY1x0267AKxVW8Jr0_Cr1UM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq
	07x20xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1q6r
	W5McIj6I8E87Iv67AKxVW8JVWxJwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vI
	r41lc7CjxVAaw2AFwI0_Jw0_GFylc2xSY4AK67AK6F1l42xK82IYc2Ij64vIr41l4I8I3I
	0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWU
	GVWUWwC2zVAF1VAY17CE14v26r1q6r43MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI
	0_JFI_Gr1lIxAIcVC0I7IYx2IY6xkF7I0E14v26r4j6F4UMIIF0xvE42xK8VAvwI8IcIk0
	rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r
	4UJbIYCTnIWIevJa73UjIFyTuYvjxUsqXdUUUUU
X-CM-SenderInfo: 5zdqwgrsstqzpdlo2hxwvl0wxkxdhvlgxou0/

wcd_mbhc_deinit() calls cancel_work_sync(&mbhc->mbhc_plug_detect_work)
while holding mbhc->lock, whereas mbhc_plug_detect_fn() acquires
mbhc->lock on entry. If the worker has already started and is waiting
for mbhc->lock, neither teardown nor the worker can progress.

After freeing the MBHC IRQs, drain mbhc_plug_detect_work before taking
mbhc->lock. Cancelling it before wcd_mbhc_cancel_pending_work() also
prevents an in-flight plug worker from re-queueing correct_plug_swch.

Fixes: 0c105997eefd ("ASoC: codec: wcd-mbhc-v2: add support when connected behind an USB-C audio mux")
Signed-off-by: Pei Wang <wang-p23@mails.tsinghua.edu.cn>
---
 sound/soc/codecs/wcd-mbhc-v2.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/sound/soc/codecs/wcd-mbhc-v2.c b/sound/soc/codecs/wcd-mbhc-v2.c
index 6bd7cf1f2..2235c139e 100644
--- a/sound/soc/codecs/wcd-mbhc-v2.c
+++ b/sound/soc/codecs/wcd-mbhc-v2.c
@@ -1622,9 +1622,10 @@ void wcd_mbhc_deinit(struct wcd_mbhc *mbhc)
 	free_irq(mbhc->intr_ids->mbhc_btn_press_intr, mbhc);
 	free_irq(mbhc->intr_ids->mbhc_sw_intr, mbhc);
 
+	cancel_work_sync(&mbhc->mbhc_plug_detect_work);
+
 	mutex_lock(&mbhc->lock);
 	wcd_mbhc_cancel_pending_work(mbhc);
-	cancel_work_sync(&mbhc->mbhc_plug_detect_work);
 	mutex_unlock(&mbhc->lock);
 
 	kfree(mbhc);
-- 
2.25.1

