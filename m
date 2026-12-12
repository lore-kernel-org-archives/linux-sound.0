Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797037918;
	b=bSzwcTv3hxMWEqIuAkBezW4NJ/plCzTzNYTMREormFbjO4F/Vk+EajIJ1F35M/VyeZfa
	 LiZmNB19+Mc7qHVSktVT+YkpEK7D3SC7tuFUANWjTgi4ZkSnDUF/Lvp3hwXKgvo1iWIh3
	 Av8S6Jz4543cqT+OliOMY9vqt60KNrE5J0YCTKMyZofnW8RyblFTvegNlWneWdKuKwvs0
	 T9/pvw1eKnuH2V4lAfuY55X9OFoI7sdbip6iQ9j+SMPwLvhoK8S9885ngHPD6ZI5bjUWS
	 LaGbcGkxz3Xnt/IcZDG3Mk0P/i2Z9zXxaVHWPggyMFNpCsI/zJ3BRjOGnk234NQfrJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797037918;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=q38diJfz4O6CUVA5+U1VCpKwO2pP1Ma5LzCERuEKS00=;
	b=U8zbC+X0YXGo/bSeImVymU5yYiGUnaYHTGUeRkK1e2149CM7uTnhQZuFUTeG1fZghGaw
	 dY6k4laYuv89kjX2LadJRM6dRl3M1z7VEhDRUR2XjCxwCDSdU5m6yH53d/FSgVLAfuDOe
	 Z2VjC5/OalDpXifhNRmO0jOo5hfKShsjJd36TA+UvUgHVx/j+dvhEjahLgrs7pCgsW3sk
	 vVTF0ppUKObvUR70nZfGo/AsYR/V54RHe+vnjB4r0d9pJGhy7UYO7Klf6Di32SXTncpog
	 0GM/jGq3zYpOpKpwLd04d2i9TBPrKhXXkYv18Yr54FB4kZeQEH1YxBN1yD+7KRr7/tA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zIhlSDiG;
	arc=none smtp.remote-ip=209.85.210.47
Received: from mail-ot1-f47.google.com (mail-ot1-f47.google.com [209.85.210.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1424606A330
	for <linux-sound@vger.kernel.org>; Sat, 12 Dec 2026 01:11:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1424606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zIhlSDiG
Received: by mail-ot1-f47.google.com with SMTP id 46e09a7af769-862b98b2e47so773149a34.2
        for <linux-sound@vger.kernel.org>; Fri, 11 Dec 2026 17:11:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797037917; x=1797642717; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=q38diJfz4O6CUVA5+U1VCpKwO2pP1Ma5LzCERuEKS00=;
        b=zIhlSDiGAGL3q5KP5sNs7o2knKnYtb4qqCPI2o69+jFvDJwZrBn1/ItO5CCFBOdPcY
         7clq7GVtJyWd8NNKT8Ru0rxujYCThq0R6vsb53uHfLRhlI48g5r+7AOYd3SsRjUFWqnl
         1JmiQ4lP+kLSuLqrRjPRiRzjrmS0hd+olJFlm6Tn/njFR9zRebrPUI/JU9WlWK3opjEI
         GLTmBqN7JmDcizWBUzcXWb44Sj1lkO335OIjMZbRCbtiNp2syJeRFRoSRNqGzbBGAGvP
         IerkJ1VAWDBRa8htYEEnwet93FVUnBdMKDsy9FakMvqmL4DOHdNnzjgG7nnhGCijbF7k
         P3Qg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797037917; x=1797642717;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q38diJfz4O6CUVA5+U1VCpKwO2pP1Ma5LzCERuEKS00=;
        b=nbOTvqwyAUkMeuC9APC8OaRN7I0gqP2Ovz5d+Tqq/PsoD8NoP9lGbk/Gy1RW9f0oz6
         H0PXx2iF6sjAHOt12QKwX7wlX186/vKwYtaSFo6ITHUQrnmNOqBSDRofL/pJTFCuWAgc
         VlCBiHJRzlwFzCFVyf5wnoj2jPq6pr7LMaoqguVvxdDstw2jUrRxZCPD8h2CGWKa9Iv3
         8Rz0+BPAeBq10mpdPIXSBwEm8ILe36PBHuqqycHQqG5ggLCvTlte0hn4sOMQ8cMultbi
         j9tpXq0E/6+SPSenoPRphr0MNJp63K3o9lDhxkEjbxEileFm4xuZnmXpwfAUn0OGvktK
         Qbeg==
X-Forwarded-Encrypted: i=1; AL+hErHbjW9pBO3uiEYno1h0q76KXtE+p10KVmfNBNQQ0UN64JVaWpMxygeS86EjFpTgpqUCwURaqtLLnyKsUQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z8/hj+TeknffRGrXZ06ugs6jqxuXa155/ZabH9Hg7xDqT2rSMgB
	Fd7D26uRt9iFVcHInkRamKrnpTad5M1atowHqoEbO31wtlNmIJueim0v
X-Gm-Gg: AZFdTZfX/WmiGneu1s32lbweSfbiVbsWow0veNColZH27lj+XOHWU79P+X8zvc37Tde
	8kLGqw7idhmDMheB30RqyW9PVJJHxz2Ra+ha8cQ4bo4J04jSr1oVWn+T5kNnFipczEmd5rm42Dd
	cwEHKBvKbzH85p4mZ/ReyzG2nFQCP9K7cG621Nlu6NbgGlTTJs9fpe3WgOPht19ffjg1q/lRYPQ
	WkQCxVPYYa+eJO658+Fz3v/ABRPfzmyBRQ9olfPa6KPqEcamx83oDu2IzC6XDq6sTxhp9gnkWEs
	ALzwwc0jRj7TnupIrYaD4nSaowKAtkRvgU4zgt6GATvxLK97ft7zTFwX+bENKG8QsSKdyAReii2
	0R3kQZm3kUtk+fGWCl99VtaOgBEs7dhtPfSIkSnGrbkiFjQywEMr9ggt94QOsYdQCCkI3oLM77b
	8FmjWe+rOdaMqugKp+of30lZ+n2/jSXxlACsxh7gDHSC1AIicNT8n7Bk1TnM4a1k7LscIWUutYy
	befyt5j3FjrHcA0lXT8314jGv2ywyhzjFdutLj8V/VIj8wNLwS+kozmDfU0uqsUopFOY6g3NIwi
	IXtE6/a/7wzUI2G/SFAy9E0CaZCxIkr3UEujqHp5T8ZP3oqIEPl0kr/k+koNai6R7P6to3ia1jz
	bsAstDrxyOr3fovhDZ+XyMloT18o1EGxSM5Vt9czUEQeDlDfd7WRIyYgI2lQL041KYo4=
X-Received: by 2002:a05:6830:25c6:b0:862:c6cb:2e09 with SMTP id 46e09a7af769-8646f72d3e3mr459884a34.13.1797037916929;
        Fri, 11 Dec 2026 17:11:56 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8646fd967e4sm221223a34.20.2026.12.11.17.11.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 17:11:56 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: Takashi Iwai <tiwai@suse.com>,
	"Michael S. Tsirkin" <mst@redhat.com>
Cc: Jaroslav Kysela <perex@perex.cz>,
	Joonho Lee <mynameisjune111@gmail.com>,
	linux-sound@vger.kernel.org,
	virtualization@lists.linux.dev,
	Yuho Choi <oss.patchbox@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] ALSA: virtio: cancel control messages after resetting the device
Date: Sat, 12 Dec 2026 01:11:49 +0000
Message-ID: <20261212011154.759806-2-oss.patchbox@gmail.com>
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
Content-Transfer-Encoding: 8bit

virtsnd_remove() and virtsnd_freeze() cancel the pending control
messages before resetting the device. Canceling drops the queue's
reference, so a waiter can free a message the device still owns. When
the device completes it before the reset, virtsnd_ctl_notify_cb() uses
the freed message. Cancel the messages after the reset, when the device
can no longer complete them.

Fixes: 9d45e514da88 ("ALSA: virtio: handling control messages")
Fixes: 575483e90a32 ("ALSA: virtio: introduce device suspend/resume support")
Cc: stable@vger.kernel.org
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
An LLM helped me write and run this reproduction test.

Tested on sound.git for-linus b4b83f473002 in a QEMU/KVM guest with
KASAN and virtio-sound-pci; a local, test-only QEMU change answered
control requests 300 ms late. With PCM hw_params in flight, unbinding
the driver, or s2idle with pm_test=devices plus a test-only sleep
before the reset, gave without this patch (3/3 each):

  BUG: KASAN: slab-use-after-free in virtsnd_ctl_notify_cb+0x1e6/0x260

With it there was no report (3/3 each).

Joonho Lee's series ("ALSA: virtio: Retain queued messages through
device reset", v34) also fixes this as part of a larger rework. This
patch is only the minimal change, in case that helps for stable.

 sound/virtio/virtio_card.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/sound/virtio/virtio_card.c b/sound/virtio/virtio_card.c
index 06eefe612f4d..8932d327e7fa 100644
--- a/sound/virtio/virtio_card.c
+++ b/sound/virtio/virtio_card.c
@@ -349,12 +349,12 @@ static void virtsnd_remove(struct virtio_device *vdev)
 	unsigned int i;
 
 	virtsnd_disable_event_vq(snd);
-	virtsnd_ctl_msg_cancel_all(snd);
 
 	if (snd->card)
 		snd_card_free(snd->card);
 
 	virtio_reset_device(vdev);
+	virtsnd_ctl_msg_cancel_all(snd);
 	vdev->config->del_vqs(vdev);
 
 	for (i = 0; snd->substreams && i < snd->nsubstreams; ++i) {
@@ -381,9 +381,9 @@ static int virtsnd_freeze(struct virtio_device *vdev)
 	unsigned int i;
 
 	virtsnd_disable_event_vq(snd);
-	virtsnd_ctl_msg_cancel_all(snd);
 
 	virtio_reset_device(vdev);
+	virtsnd_ctl_msg_cancel_all(snd);
 	vdev->config->del_vqs(vdev);
 
 	for (i = 0; i < snd->nsubstreams; ++i)

base-commit: b4b83f47300256700a727bf3a5fc3b18fa42ae87
-- 
2.56.1

