Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798201461;
	b=NGmb9Fsv8Eh5ZnFOrinFKu6z8KnmvTFmmdPW8tIPg6xIcIfWwi/5i4fkSUNKGwOvV9RD
	 JW8vVkHOAbKUNY/dFQuGu+3lgaFe5hgzRBIuuANgX+TKp9K+f5N19NkDffA94ir/8oUZs
	 XWfDtIxL7+1lbyWF+n4Z+KE+WT7sW0uIe4W2bCkVZES7Mjyr8zXUarh/RddRDBnxMdCUR
	 Pub2ekMpq7WztHehMAcBIoGot6JgYIlf7NzejsVOVKt+3B49Ki4X2RnfFtFeMyQMDWNQw
	 +MLQEFjfI2WcsYzE0lcuhVKZrP5no8P6MhQM+1uCqLHzWSNK5NZZaBOS1wLGSi938rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798201461;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=irx/BCniusWQr4uz8LtWahs0jhCDouv7AisIAKG5pBk=;
	b=jQkROB5tHIRNXk73gpVB+nloyGrhyqMlxoNaXB/4+W3eZP96bzrqx34jCg+igt1lkjOc
	 2f2bhJoyB8WbgH5ZEpsCqtah1kCzE2qNFtjowuRX4wD4Wo9V4cD038ANBp8hlDLFnc7LE
	 fyHo85nGDaOJ7ffYZVGqOPML9xThaybSeqwFrN3eIoFAQn/RkqrWyy/u8Mj2PuX2JBMSl
	 E4ppOMxVoyk7TMz3bgROlcKLp3hyxnVMnPVr525+ArE4eLX5Uga+UIFZart6IVtOv6dVW
	 dOSiv+UNfkbJarBnmFWvXJP8jo/lXI09byBPvMyfJLjePzQaWRVCSTs5eqTPN7aLCyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BeXYTbFT;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5347A606A31A
	for <linux-sound@vger.kernel.org>; Fri, 25 Dec 2026 12:24:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5347A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BeXYTbFT
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4f1579078b9so414495f8f.1
        for <linux-sound@vger.kernel.org>; Fri, 25 Dec 2026 04:24:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798201460; x=1798806260; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=irx/BCniusWQr4uz8LtWahs0jhCDouv7AisIAKG5pBk=;
        b=BeXYTbFTDpCL4D6i8Ey01nZIhhQNEAZ4QVxlZ9Wl0Dtw1ayE994pw2oP35GKlnlJnV
         dkw9x9wmASGbw3hzSz7X0icUNYX2W8nwzjluF42+qQrlb0yXJADbiH70i+0vIQSPaW/y
         2YtenFYAKJW/prtVZLl+zcwwoxZEFXb7M8ijpr/XepKCCSi86pbUVOD41ZAx/LT3yUUk
         NKj8Y3+4PnIKK/Z3/ct2hovgSCFIFhigjOcscMwVyhD0fW5hmr1NmXyhO3TDZ1QBNA36
         gGUVt9vZ5P3AUDciXPWn4eIIDp7rzg1Xf3/qOxFk3G0Z7lPntzQvYCoIpuZzuvFLOl2R
         yd/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798201460; x=1798806260;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=irx/BCniusWQr4uz8LtWahs0jhCDouv7AisIAKG5pBk=;
        b=Fj0EG7zB7JjiF/g/1QllYwBYYiSPxqppPImKVwDQ3uTlWumLiCiyLS0uQUonO0F4ds
         ZRqti3YYX0zDibI+gPrf0dZkivBD5GyTqycDZ87nVcwUR9USwT42Yy5VEmKCtYrQId0Y
         9GF92DC0gmX/n2vHj9ROrohcvMuot2sLm3Li6Ei3BFYP0bh1+yMrdxPrEZ3e0JcB+qDJ
         W0IAFcm/DHTfIpokzQ7zGm0TTjSi7FR4GQd7qCAMZWzKXgLff16lj8WnoADR4q/e8E2/
         qL14QCKGNCcAgDdvaC+QjMiKGPNqtGkyZ465ANraweOV9wNuoR9fjtWLmPkMbhuAygNK
         jvdw==
X-Forwarded-Encrypted: i=1; AL+hErFzMqW7XaVOvuMKMF5TX9CHVeSl2Ie2QWYhk36OWaGI8+64m/EuWvjPD8VuhpwoH0QfbkFVqnRYf5qWyw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHMTa9OEpyZQ4ya5MPJbtHoTnlM/0H6/lq25PyjjWToEOOsn51t
	+rB3u2MNcy4K4kjC3nbDFxeIITOupYZJpcgAiTLiV5vF/bZ92869upnU
X-Gm-Gg: AZFdTZcR8eiqInUeSKfK2k2bXqLTR1eG86DgTrdol9YjJ8amxjSa5t5SWoUM/ivakwu
	z8BvKZjhR+3phZI6egtwf6ZMq19z/HhUJxLLA/Hdah75wNGcyBRjxXS8lkcGwolh2b4DljzZd4+
	BWQ/Wkx2JfoyUJyA+EtI0RW75vit/UKk+rNXjs56JjkCWJoctwWKTIFkFUAz3j7N4T14JMVgWL7
	zEEt9ez1uGNWzzZfaeTN7l9WFXurDjzfiu5sPiYZ7QiT22WuYNAw67/psSWepTVoe41Z7e6ffNC
	aiNz+YJZtjfHBh9mu8WbTDcwz09PRvPzN22YPWAIcxwpJzsW+i4Bmf1cYluwp7bLQP/XdraQ0pu
	QMk6RBfvgijKUlOyEzPWrImO4D6DmNgI64UaHkcNrbi2zg/w3Spv/gWVIE4a9iAbNWmuSgAj68h
	U/KtGphhmImZU6hqKLpIlJI+R6W8dIVRA7uIlXM8NdJSFEJY4EhcETkRr26VlU7gLfLns2037+k
	O5W5aDRh2Y1nrclUTj8iDdjkYApHRMpyPNBxZMkQA3htvZCulnA7Q012n+gbTNQ1ZU+8OO3ANP5
	3zx/NJLUVaYegivJQxK6YqXnY3xnaQP2KtJeLsbMIR3z/HmqDl8TO8qea/WlwYjkCMvUbkEv4VE
	=
X-Received: by 2002:a05:6000:288c:b0:4f1:5f0d:8da8 with SMTP id ffacd0b85a97d-4f15f0d8f9fmr295447f8f.11.1798201459468;
        Fri, 25 Dec 2026 04:24:19 -0800 (PST)
Received: from TRLSolFedoraOB3 ([2a02:2f01:f01e:8c00::1c1])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1413a372csm17950112f8f.16.2026.12.25.04.24.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 04:24:19 -0800 (PST)
From: Antony Tirel <tirel.antony@gmail.com>
To: Mark Brown <broonie@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Vijendar Mukunda <Vijendar.Mukunda@amd.com>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] ASoC: amd: yc: Add DMI quirk for HP OmniBook 3 (board 8EE2)
Date: Fri, 25 Dec 2026 14:24:10 +0200
Message-ID: <20261225122410.376274-1-tirel.antony@gmail.com>
X-Mailer: git-send-email 2.98.0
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

The HP OmniBook 3 Laptop 16-by0xxx with board ID 8EE2 has an internal
DMIC connected to the AMD ACP6x audio coprocessor, but the board is
missing from yc_acp_quirk_table[], so no DMIC capture device is
registered. Boards 8EE3 and 8EE4 are already listed.

Add a DMI quirk entry for 8EE2 to enable the internal microphone.

Cc: stable@vger.kernel.org
Signed-off-by: Antony Tirel <tirel.antony@gmail.com>
---
 sound/soc/amd/yc/acp6x-mach.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/sound/soc/amd/yc/acp6x-mach.c b/sound/soc/amd/yc/acp6x-mach.c
index 13703f6..cf86021 100644
--- a/sound/soc/amd/yc/acp6x-mach.c
+++ b/sound/soc/amd/yc/acp6x-mach.c
@@ -823,6 +823,13 @@ static const struct dmi_system_id yc_acp_quirk_table[] = {
 			DMI_MATCH(DMI_BOARD_NAME, "8DC2"),
 		}
 	},
+	{
+		.driver_data = &acp6x_card,
+		.matches = {
+			DMI_MATCH(DMI_BOARD_VENDOR, "HP"),
+			DMI_MATCH(DMI_BOARD_NAME, "8EE2"),
+		}
+	},
 	{
 		.driver_data = &acp6x_card,
 		.matches = {
-- 
2.43.0
