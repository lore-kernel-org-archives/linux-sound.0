Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797815857;
	b=5IsIMDIzaspeCaAJOa34H3r+dC7y0uJ0dcy2PcIABgH6/HvOFkIQ1B9jSA+JhusuufG+
	 MxZp4pbM5itAP9/KUE9kGODGqJCHUGgFFoIRQaMyrgrr4VQ85dEo9+9XtrqTcjezVHoXi
	 LmMWx7vwguC22VlZYWvlD9phssY9BwfMbsqWf8NnMZj/lY/I9kzfnmTUEcVFl7tPPMpXJ
	 VJ5+7bcUUetZj4Sw7obfNnBCv1hh2+GeGPWk/tL/I2JulM7yZUkbgiWTevv0enT/CoixC
	 lmqhd0h9IST2oDahihn4R/ztVcVNPdWZ2wseUEXYEZIqXCUFN66JYcHlcX9fPb4Rq9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797815857;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=yaSJvvwBqQlS38gt2dbXa7nzYe32NHdaSCUr5LUQRdw=;
	b=uR6M2UpcYoKwxSPvXIN2sI0VsaURCRzywXzJ/tzBmYLSzGEUZj5+a+b3D5ZUCRHnZGBO
	 NNtGUh8euBctsQUHTrL3gHZx6q5AYnqN2FGnxox7xQW+5XipdwIBBLYvkN/1QtnYhPb7/
	 N2zLgy8UoUanNarOqYSOhwqXv0oCAHpRGsiI4/CRIkKZHoqYU5pe1P6HE5zih5R3mMku/
	 BhfuUf6N2cPt+jO5+pM6MgOpdKTkYpQsvxCIUASBeXfK5XaLZti3QDJM/tNCp+n2Dd8io
	 UySqBU1WeHRj4geFIANk2Jelg2Co6ROurtD/Q0A+pymn6wKCjAq7O0i9Fw0jw2kzG5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v0xepd+R;
	arc=none smtp.remote-ip=209.85.160.176
Received: from mail-qt1-f176.google.com (mail-qt1-f176.google.com [209.85.160.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98B73606A338
	for <linux-sound@vger.kernel.org>; Mon, 21 Dec 2026 01:17:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98B73606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v0xepd+R
Received: by mail-qt1-f176.google.com with SMTP id d75a77b69052e-56073bddeb9so11896341cf.0
        for <linux-sound@vger.kernel.org>; Sun, 20 Dec 2026 17:17:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797815855; x=1798420655; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yaSJvvwBqQlS38gt2dbXa7nzYe32NHdaSCUr5LUQRdw=;
        b=v0xepd+R2aTyspgeCe2EdBaYgqt2a+MfKqEiKb4E9+qDZjrbI17ziHlIFkXpeDkBaw
         oIupeJ1hhf+3YxJrEmgjBdny3lt2jE+LyEz4iye8YFaHe5l7T7RuGZUX1WU//UxX2qUc
         HY/kJFC+LG5wzbeuLJRTtTsQjmnfCB25rmGrKzcjuqQE7H7WevEWxMIrQR99DzfE+eBy
         6j6NDHaF99TzMOycxtap0QttqgepsLxC2JgCXE3kv3Ceb5u+uml35akRF+QGuWwzI8P2
         YNIgtSJgJlU4mJWaghjWi2f336DRYBLMdSo6kulYUOgSUrOWH7uTzjZB6nrHMnur5uVj
         ZrZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797815855; x=1798420655;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yaSJvvwBqQlS38gt2dbXa7nzYe32NHdaSCUr5LUQRdw=;
        b=2pAqwwxTheKAZyPRTQHU+XOMfiDTkebv25t7VD3UKeuFSTRxUMY8WG7Qc8qIxBQANR
         76KdFg03xd0daH1j01W0GxA6anMfe12p5/iqaXwh7Gew7PKXXYb1yZ++NAmZsC9Nabbn
         JJ+96iU5zXupCBL5mXlI1z/Ex+YL7iUuhxkYBrx7um+n7LlM5xZgED+gPdrpeaNxfjF2
         1SaTpDV/imjQlz0hGEpGGc6gST46hSv7lOqI7o/IkzMnu0zlLpm/TQ55x4EdGE2fhvFt
         IBiMv0kdsdeOw5EGgaPlUZj6WrMe7KWDPt35jRJh6CbSyXc7xJboG9ri+QtEDkBjdFXX
         3k7Q==
X-Gm-Message-State: AB4q+uHe0Q0xvpjHph826GMFVUsrou57qpKOIy+oRhSvQWUx6OskjhDS
	WVRn4wuycrLBMwMIJX5gzoobDPvLrXGRGXDav5h8suOWy76fhPRRqbb6
X-Gm-Gg: AZFdTZc08+gSBmPLgkvPFSa5opuagQr7C1a06FpeOM5YCJMjp7lCs6LZvCGiiv7So4B
	AVKvlfbGShu4tG4vY+gvX6uJwgGLi2E7n5oVtCKJ50nvULAZFkxbDJ+6JBj9vQZjlwgKejj7nn/
	eW1iI/M2WJ/EZtdYgie5aiNz/b5kPYmJhhHdxwOrAu29RfDzs3w9CrkNtbjuFsNQoHiiCM1kbUQ
	U09/BJGKtvRKPymzi/DopdRfuHLhweTv0Uluuk9XRSenk4gl0qFl/HI0/AfBqF1HXgD7RCeR3U2
	1J9KkkdjG0X8irPgneRg+b864iIhQ5XteLjmQ7xB6lgtygAAe1dpSdq0ZhKYEU3DWYFEckHNnib
	KvG9yj5wyr8TFWFaA7u+KJp8zt7lgpP86F0GA0JEisbry86z5N7TMfbx7gQEUZc55N7gvXUQybI
	LDcu+/wfkofD+GWVVJaQSP4BErGeVJdcrSkTmrm4c0ibalcm5455olDG8i8f9RWq/i8+2k8PSpP
	9/lG3Jt6XiQeavs+rsaKNTF9UqAqPJUZF8bQbSFWYy1IQLyWBsEMOtWpIwcwnWV6phK4nj9iqum
	KBOmmIstRnRN9cZVSXSJThco0uA5SiU5hee1EopW6zd3pddvzvUzPJ87JtVdBwDQZBLgwScpmRF
	7CqH9MxDM6CW3FTv6wve/KzNHDPtf3A==
X-Received: by 2002:a05:622a:313:b0:55f:6bad:5982 with SMTP id d75a77b69052e-5606a6767efmr77972251cf.25.1797815855457;
        Sun, 20 Dec 2026 17:17:35 -0800 (PST)
Received: from LAPTOP-DPAKMOI4.it.purdue.edu (pal-210-106-74.itap.purdue.edu. [128.210.106.74])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-56073e16097sm36347591cf.22.2026.12.20.17.17.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 17:17:35 -0800 (PST)
From: Yifei Gao <gyf161023@gmail.com>
To: Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org,
	Yifei Gao <gyf161023@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH 3/3] ALSA: hda/intel: Remove the chip from card_list before freeing the card
Date: Mon, 21 Dec 2026 01:17:17 +0000
Message-ID: <20261221011723.18120-4-gyf161023@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221011723.18120-1-gyf161023@gmail.com>
References: <20261221011723.18120-1-gyf161023@gmail.com>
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

A power_save parameter write walks card_list and the codecs of each
chip under card_list_lock. azx_remove() takes the chip off card_list
only in azx_free(), after snd_card_free() has freed the codecs, so the
parameter write can use a freed codec.

Call azx_del_card_list() before snd_card_free().

Found by static analysis.

Fixes: 65fcd41d371f ("ALSA: hda - Check the power state when power_save option is changed")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yifei Gao <gyf161023@gmail.com>
---
Compile-tested only.

 sound/hda/controllers/intel.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/sound/hda/controllers/intel.c b/sound/hda/controllers/intel.c
index 5db800f48..b50c2790c 100644
--- a/sound/hda/controllers/intel.c
+++ b/sound/hda/controllers/intel.c
@@ -2483,6 +2483,12 @@ static void azx_remove(struct pci_dev *pci)
 		hda = container_of(chip, struct hda_intel, chip);
 		cancel_delayed_work_sync(&hda->probe_work);
 
+		/*
+		 * Drop off card_list before the codecs are freed by
+		 * snd_card_free(); param_set_xint() walks their list otherwise.
+		 */
+		azx_del_card_list(chip);
+
 		clear_bit(chip->dev_index, probed_devs);
 		pci_set_drvdata(pci, NULL);
 		snd_card_free(card);
-- 
2.34.1

