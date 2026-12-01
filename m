Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796122038;
	b=oDZicujlsYv3UoX2vRV1pLKxBvKckz0g+czclaTzNeE6k9hM+Yuyhfpv94/IaewoX5rc
	 G4hfEJyplnWjSARPQq4/qquO5e/JnSu2MawSqc8venaD21pzDcHBqd1uwGZF7LO7A88MR
	 l7z+6500cBx9YqOV2aD6Ao1bX5J+eZoqMjwJWr8Cjvyjty0hcpobAB0i72xG81rgrThJj
	 gM3+LLpkkbVeidw2E99sWZ5Os8Hrnt2UD0S6Avile/JabHFR/cqJP2lwxoCJtUdfNNUWa
	 oC0M9bujg9GHVyIWI2B1aq5xkHvBRtFhnfUWQswhcObWjYO8/jB0IRVrhbG4CSW0kgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796122038;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Type;
	bh=/8XGqeYuGON4QfFcdprlfl8De80C8imGjCKx2mYhWIg=;
	b=sryEE0izwnbF8bilOhjVJCdcH0KoX14vKO8xnelQRcHlIwF7hQUSEOqGc4rQbZRFLDjF
	 JGNHJLw6XlNEfmyol4G6J4vpRnVw40jQkou+AepkxjmoksKxxi3ez53MKKqLJtaDMTdV6
	 SpB0QSPf037GUF+anAbtFB7eF3aHuxw5j9QmePwYH7sFbqdIvZdv+8kicJVLAjiq7Gj2e
	 X98kMs5j3Yu4bY7A0mJipVmt7pcJErHaS91Y2rGKlItWvze54w6K+2vAi5/3BaXVOkyLl
	 mBzDTzemzvXfj4p0flXIA5rOCKBqQgGn1gtb3iglIMyrmHxwMXRQj20IVQVO7x0yFGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arduino.cc;
	spf=pass smtp.mailfrom=arduino.cc;
	dkim=pass header.d=arduino.cc header.i=@arduino.cc header.a=rsa-sha256 header.s=google header.b=GT8xVBaO;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C675606A320
	for <linux-sound@vger.kernel.org>; Tue,  1 Dec 2026 10:47:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C675606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=arduino.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arduino.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arduino.cc header.i=@arduino.cc header.a=rsa-sha256 header.s=google header.b=GT8xVBaO
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4a5b2be99a8so90207465e9.2
        for <linux-sound@vger.kernel.org>; Tue, 01 Dec 2026 02:47:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=arduino.cc; s=google; t=1796122037; x=1796726837; darn=vger.kernel.org;
        h=content-type:mime-version:message-id:date:subject:cc:to:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/8XGqeYuGON4QfFcdprlfl8De80C8imGjCKx2mYhWIg=;
        b=GT8xVBaOgUbx8CmbnVymhH7xiSKuuy7H1KDl9PHC4UT6y08GIf0Vikj7BViIbdaDQI
         0l41yj4A++UrT6VW3GtJge2W3STgh0MwmlDhoyvID3PRan6Mer5n8FIcQfEmeWsoDvsM
         2WtFBgUn6nIlQhxa0pMIxbKkOrk2FP1VVqDS0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796122037; x=1796726837;
        h=content-type:mime-version:message-id:date:subject:cc:to:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=/8XGqeYuGON4QfFcdprlfl8De80C8imGjCKx2mYhWIg=;
        b=bIX2hk2bzihnVl+MSIIqtJ2PUcOJyRFc/MX63I5ikK4zrsgUJa8V4TE+BKCDQ+QVCc
         QTEb5+J3Ga2zuHcaiHgh2IEvtngrYK8NmlsSpdeH/aW9wt6UUpcfB5g18LwaZt4tpt2y
         KiL2cuzy64FbwlDZ8I4rSQu6F2e48hEUg1gXyHT+aZAHqu64OPfVLvK87IEmetkuweXW
         PtNWxUWS0pqAxr85NuBnGKA/CG/EoGvNQzrMMWfGWuXjI9jAX3ybjUQ+wLlSYqvP6olb
         6G2aNwY0wU8qKjptKr8wky9EbYNuwuT4waRUI1ABObMsAzcHYuol8DgC5kWKRDWo+7bu
         cWVQ==
X-Forwarded-Encrypted: i=1; AL+hErHMjqR+O2PvquPaYqvHZt+vIZcJ00Nl+xbjrUJyFkxTppHgUn4THa1AfrI5dT6A0lxfSWw+1NuzbFM1Ug==@vger.kernel.org
X-Gm-Message-State: APuU4Z9HM0GM2s5noxV1cxTAPQR08lwMPWEoYoB8q/r9hSnZCa0dUXBr
	G19gY3CZchYIQt4q+wEtNZw3BKXHimJoEDAeGXpjxb+v/fklyiJumPVE84XUBCdRog4fdsgzEv/
	fTqu6TGlJaHmBYcIKIWFwSKV8Z8qIDk7lW6zPqjwFX9ciGGt5x9Y7R3I6nw==
X-Gm-Gg: AZFdTZcew4MeCG62MNRBURQ/5EDAhvR4kLNIh11hwVcohNvypE1XDwm4vnFQY8Iw7jN
	SVJ0M5BE0VEjxTKXyjRsrhNv7/nIs1on2XsQ3bSQl1IsCQWEIQIu5rwhMzyJEdDlhKfhD7Fd1l+
	/AWQru4+KtEUQVPxcYR4S7EirfIlaMQN0fuVEJjodoY1D9xAFYnIMXOw/f+t3RCeUz6F1SraEy0
	wg3qxsdbYw7nNFLSi2AV1cGLQhkgdQf4YfB5Gdv60fhNHcWiTlQ5DZyViXcDIVxkmPDaGQpK/nV
	B7muxisrJ3Cz+ASOsgAlvTfFcQktYUmrCkr7CPYg7DZOKKhRPt9quFcntPO22bwzJ2MdciKDUIB
	slu2ZUG4wq2aHK2ufiD8Gr9Q2pGVTLxDf1mxJuKbu6x1OZOI3LzofVK0qqkVE1sWMuRJa22i7/M
	/Yt9FjaHPzZYuA4x+94MWN+jGtixH0N993f5Wc6jXcRKdQro5VHRxPm9nqTg5D3foO6Orh1VZSi
	RkwCLN41U/2dY9k0DqHNLPe5oXFMLcmct1NO0CM0Hyu/fQvgDXCSjK6JcfHTjcS/XW5FHoNvTZd
	DztVxvqiJdatwyH/2NL68rJ7cRFDnENp2UnMoCyYZf1AVILnCD6Z+0t+G4uiroU=
X-Received: by 2002:a05:600c:6290:b0:4a3:59c9:a743 with SMTP id 5b1f17b1804b1-4bb8882a21amr683042695e9.27.1796122036682;
        Tue, 01 Dec 2026 02:47:16 -0800 (PST)
Received: from riccardo-work (public.toolboxoffice.it. [213.215.163.27])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88442693sm921943265e9.1.2026.12.01.02.47.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 02:47:16 -0800 (PST)
From: Riccardo Mereu <r.mereu.kernel@arduino.cc>
To: Vinod Koul <vkoul@kernel.org>
Cc: Srinivas Kandagatla <srini@kernel.org>,
	Bard Liao <yung-chuan.liao@linux.intel.com>,
	Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
	linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org
Subject: [PATCH] soundwire: qcom: skip DPn_BLOCK_CTRL_1 for ports without a word length
Date: Tue,  1 Dec 2026 11:47:14 +0100
Message-ID: <20261201104714.142340-1-r.mereu.kernel@arduino.cc>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="US-ASCII"

From: Riccardo Mereu <r.mereu@arduino.cc>

qcom_swrm_compute_params() fills a port's port_params only when the DT
gives that port a word length (qcom,ports-word-length != 0xff). For the
other ports port_params stays zeroed, yet qcom_swrm_port_params() still
writes bps - 1 = 0xffffffff to SWRM_DPn_BLOCK_CTRL_1(offset, 0), which
is not a data port register.

Since commit 55207a5b6959 ("soundwire: qcom: add multi-master support")
the port lookup warns on port 0, so on QCM2290 (agatti.dtsi leaves some
RX ports and all TX ports at 0xff) every boot now shows:

  WARNING: drivers/soundwire/qcom.c:1174 at qcom_swrm_port_target+0x68/0x78 [soundwire_qcom]
  ...
   qcom_swrm_port_target+0x68/0x78 [soundwire_qcom] (P)
   sdw_program_params+0x334/0x804 [soundwire_bus]
   sdw_prepare_stream+0x128/0x304 [soundwire_bus]

Skip the write when the port params were not filled in. Such ports keep
the block control value they reset with, as they effectively did before.

Fixes: 128eaf937adb ("soundwire: qcom: add support to missing transport params")
Signed-off-by: Riccardo Mereu <r.mereu@arduino.cc>
---
 drivers/soundwire/qcom.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/soundwire/qcom.c b/drivers/soundwire/qcom.c
index ad28a0fa345d..aacbd9e86fd0 100644
--- a/drivers/soundwire/qcom.c
+++ b/drivers/soundwire/qcom.c
@@ -1209,6 +1209,10 @@ static int qcom_swrm_port_params(struct sdw_bus *bus,
 	struct qcom_swrm_ctrl *ctrl = to_qcom_sdw(bus);
 	u32 offset = ctrl->reg_layout[SWRM_OFFSET_DP_BLOCK_CTRL_1];
 
+	/* Not filled in by qcom_swrm_compute_params(): no word length in DT */
+	if (!p_params->num)
+		return 0;
+
 	return qcom_swrm_port_reg_write(ctrl, p_params->num,
 					SWRM_DPn_BLOCK_CTRL_1(offset, p_params->num),
 					p_params->bps - 1);
-- 
2.56.1


-- 





Privacy and Confidentiality Notice: This email and all attachments are 
confidential and for the designated recipient(s) only. They may also be 
privileged. If you are not the intended recipient or among the intended 
recipients, you may not use, read, retransmit, disseminate, store/copy the 
information in any medium or take any action in reliance upon it. Please 
notify the sender that you have received it in error and immediately delete 
the entire communication, including any attachments.
