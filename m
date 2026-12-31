Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798692353;
	b=oGt9bzHFFcEfOIYQBXytRxq0kIKNQJ3TSYMQKBNRFKhAzdvT+jS5SWQihyJE7shufPf0
	 wv0GbUfxzDg5G4G0KNucD6NAtLoT5e3M4fkJVyeu2JrVMcUrGjCdy70KlScoNYXic6pqt
	 eKErfUNuVQ2NWo0pLshD1jKSGYnCj25fU9wEvseEXFVevnlSyy3rHZhZWOt5y76N4ji6Y
	 LdXdGpjhcAEYewIjnZ86YBPZiIbC+0gCsF2gc+Pjku1CdNXn6EKE08AEzCJKeEj4sms1s
	 thNbsgSqgsY9Byyv423OKRUYUqz/RW4SHFoXPgahgSvFjcp00Q6awFUtQjSlNFjvlrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798692353;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=v4MjXKgehm0wtGi0BlTwnj2U5ORXkUDzT61HyfdIquw=;
	b=b469Z1TWa04/yzJVN27i6nZESRK37zYQ/LkuEAvh44pAZSlvwjiA3/ktOyYM+m9xtbc2
	 JJjFqq8wW815Yo3eOaDaEreXEZ04SSfR2LzGDfI//7RtO1u6ZvVY59dK1D3OW11NT9kPv
	 BBqeVZ32tEJAHCWKSpR54mnHtAA4g4Q23UN5/TJbJQA/kaB6L/eG/VDVlQi/nD70nyOZP
	 Pal1m3a2n66HhEPNcrGsoFYslMpCzzQbhzAMtbhoFouDpYPbY+zdFlQy08/UW6QDnQUz+
	 vPftwQ1rEDeE8rYcck6NU7ktZGpnMXSrnV0M4X75u6zlSm5cXJgJxaghdPByFzPWdHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LkXR12qp;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FC0F606A683
	for <linux-sound@vger.kernel.org>; Thu, 31 Dec 2026 04:45:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FC0F606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LkXR12qp
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f775b08c86so42839665ad.0
        for <linux-sound@vger.kernel.org>; Wed, 30 Dec 2026 20:45:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798692352; x=1799297152; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=v4MjXKgehm0wtGi0BlTwnj2U5ORXkUDzT61HyfdIquw=;
        b=LkXR12qpnfOWmWgiBSWh8W4TNHL7fyIn2hoEIi6nugtkVroZ9s1XyHiY/WBLvMww/C
         VkWbDslU2u3qSc7E4P/5OTkEGRXK3KjbiRGkmIJEnZqVaGYcDA9PfYHj4uo+vivRsAMi
         Ec2A9g5077/kdV4YKjiS+VkXkPZdcByKOnbsO4sdBfuSjiwXiVQUO3UYdXBeEPJmoNoI
         +Db8iZ/tYNpRZjCecbuCjObCE0u8xAvQptVIUiPEPwn6vE+HhTNxk/5Ig3dmJmfULKki
         1Xl6Elx47QVBH7qlEFc6Csd3C3h8FZOqYYw4W3d5TtIKUIHjVfhqzNulmC2joxVRsoEN
         cXwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798692352; x=1799297152;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v4MjXKgehm0wtGi0BlTwnj2U5ORXkUDzT61HyfdIquw=;
        b=Guqlue8lRWaBHVcsSP8UqpHcCrLmZvvpjwc5Qj/ryjWR3pzh8PEHr0O3sGMijafH66
         AVr+1IKvbXHIlOSwItzgUDlRs6l34WNePmA2fjWjuhqzDPju21emwVlNnK1SYlNHA4h3
         bLXBmeMRJQEMeLJpx2r0ML+bvQWHgP2D/UPNsvuInjUjjYD7KFzyhOQQnlYRVYWxgqIr
         z0iJMboHXKj7rldfgSAMfp04IxJxu+8/AaiB4jzAEyJJQ49usQABCpoEa9kZvq+s31cZ
         XtE3W/3DIxCTIOZsd04rZ8UpZBRdEpPj+hdubUJPPH7xgTb/sN4mh9ICXWj6TtDwgWCq
         H/Rg==
X-Gm-Message-State: AB4q+uEIFkwwk2E0cVCyTFvFEBopFiR6OXtLCr2bthQ/bU7Gu312lOeJ
	ZQBOFG7s8wNItdWkYpiWUfFg/1homGban45VAjRc6u5QtBJzl8h24eHFJJBAUDKk6ug=
X-Gm-Gg: AZFdTZcfIlVOUHi9YC54IyhOnUeKSbJYNTM3sJHXNJ3GAHayBkgLlOXm5QFoACHMkZr
	D6UpFeipeDZOc1CwdJy5/Y4CYbHV+aiWu8uzp7nnzbhZ1yYjk2HtDpy5z5XPy7936uujO1DQW2G
	0/e6ECGOnNaoNTSaaUfyT0DSlRCaF4EVn4/7/+y4yj00dosqCTkI287PJAdVlTNgh8JbM/HK0e7
	UaBzvfYFcRd4TAwcJbjG8AqsaTjHHESxH8a4a+ICfiGngbFoAnDLbiNDn2pw2af9BFnTpCDvoPy
	6mDRtAHeX/8xqqQkunxRZaNQHl9MznoeM8fQaoizgi6goTnn578PIixMNATlBCre68zKTsW+iHh
	VzrN+5eGb//fWKnGOumWsrYs1g9mM9nkah2ueQlfenZ4HkfoZ7VF9BrZhcKOBVG8qtcuSV5KDmY
	6VXaW6LM2kSCUclXNg8iuGs2XbwlRRdujbS4rkUWMjDsp4bvsN7bjMjf8fgJrrtNIrgCTiLViHL
	lkf5YHLEJbAMkN+boG4cMxMr/9PUs2Tvy/RO9PY6XJnUs7rFGwoQtq5mbLi96JeQy79KpLAFpC1
	fvaNYkCWjQjqKO1Qyx+lGSsKCsmSc/f7gIUumVE5RR949f/nxyG7Z+Q=
X-Received: by 2002:a17:902:ef4e:b0:2f7:4025:d0e with SMTP id d9443c01a7336-2f772395ccdmr194674185ad.32.1798692352508;
        Wed, 30 Dec 2026 20:45:52 -0800 (PST)
Received: from cqian-s3.. ([175.159.214.250])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5a1a9c691sm231422335ad.28.2026.12.30.20.45.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 20:45:52 -0800 (PST)
From: Ginger Li <ginger.jzllee@gmail.com>
To: Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org
Subject: [PATCH] ALSA: usb-audio: qcom: Read dev->udev before dropping the mutexes
Date: Thu, 31 Dec 2026 12:45:48 +0800
Message-Id: <20261231044548.742555-1-ginger.jzllee@gmail.com>
X-Mailer: git-send-email 2.34.1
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

uaudio_send_disconnect_ind() drops chip->mutex and qdev_mutex before it
fills in the indication:

  CPU0 uaudio_send_disconnect_ind() CPU1 a QMI disconnect or release
  mutex_unlock(&chip->mutex)
  mutex_unlock(&qdev_mutex)
                                    guard(mutex)(&qdev_mutex)
                                    uaudio_dev_cleanup(dev)
                                      dev->udev = NULL
  disconnect_ind.slot_id = dev->udev->slot_id
    -> NULL pointer dereference

Read everything that belongs to the device while the mutexes are held.

Found by an experimental static analyzer for concurrency bugs. The
bug was further examined through source-code inspection.
compile-tested. The bug was not reproduced.

Fixes: 326bbc348298 ("ALSA: usb-audio: qcom: Introduce QC USB SND offloading support")
Signed-off-by: Ginger Li <ginger.jzllee@gmail.com>
---
 sound/usb/qcom/qc_audio_offload.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/sound/usb/qcom/qc_audio_offload.c b/sound/usb/qcom/qc_audio_offload.c
--- a/sound/usb/qcom/qc_audio_offload.c
+++ b/sound/usb/qcom/qc_audio_offload.c
@@ -353,13 +353,14 @@ static int uaudio_send_disconnect_ind(struct snd_usb_audio *chip)
 	dev = &uadev[chip->card->number];
 
 	if (atomic_read(&dev->in_use)) {
-		mutex_unlock(&chip->mutex);
-		mutex_unlock(&qdev_mutex);
-		dev_dbg(uaudio_qdev->data->dev, "sending qmi indication suspend\n");
+		/* dev->udev can be cleared once the mutexes are dropped */
 		disconnect_ind.dev_event = USB_QMI_DEV_DISCONNECT_V01;
 		disconnect_ind.slot_id = dev->udev->slot_id;
 		disconnect_ind.controller_num = dev->usb_core_id;
 		disconnect_ind.controller_num_valid = 1;
+		mutex_unlock(&chip->mutex);
+		mutex_unlock(&qdev_mutex);
+		dev_dbg(uaudio_qdev->data->dev, "sending qmi indication suspend\n");
 		ret = qmi_send_indication(svc->uaudio_svc_hdl, &svc->client_sq,
 					  QMI_UAUDIO_STREAM_IND_V01,
 					  QMI_UAUDIO_STREAM_IND_MSG_V01_MAX_MSG_LEN,
--
2.46.0
