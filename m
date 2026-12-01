Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796152213;
	b=jj/O/aJPManadNd/++ILHEJNRGhxr1r8HEEF5vN6C/XcRHbHNmrmbhXyEooZRRu+I4Ap
	 AuMLxaiEfsNTqk14SWa6+mjHveVyfYbOiZtn8+WVClXcWiWFz35EmXrEqAg4n9de8Hgk0
	 DcjItD92u9S9Rnfmb5RR+9aZxQ6MVIdcWd7kNufwtxWLCvXj50AP9yYDSZBZr5EJ/WU/y
	 s8IuoxMYfa4VgQxhMdZR1QUgWfu3tBSGia1pxNko2GQ0Ox4Q/xOJEU4gHtEOSdJwn521i
	 SAGmuP1ZcZKwIWJpmLpFh/9rA96Ha347ua6mW6WxTXUW/ivvnX89W55Fg20QHE05Afw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796152213;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Y3wQbb6qI06etnkswfzJmIZspESchdLaeB2F51ppCdA=;
	b=c+70JgeBtQh9nbRT3EuGlZVcajlWU3XNT7lbXbRKq1Kea/ZTcnxijtM6M++m26O9d3F4
	 QZ36+7RgyjThYbKeogJzvf+2umDOHBdVnIhdrOU1/3IiC/TWCUD0LEqsLWDFzfTkYeLEH
	 gZRD1jHDRwrd8iCucL4xUZTi0ciaHRbU+ZQnnlc7k03tlhdLT24QxRnczn6LDW9zeG87e
	 V2FAmRru3Fw913452dkcX07IhJPYsp5/prRcTuoHp1d25EALrFNCxTg7PEBeHnILBIE87
	 8Bp/UhltJ789RxJ0qFSKYpxpg03InRH+deeG8A+0kOjmG53Cfqm2WqVG4lv547CALtg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cECJ00y0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B464606A32A;
	Tue,  1 Dec 2026 19:10:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cECJ00y0
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796152213;
	b=kkXh5TioVjI+7noXkLHCn5/goxpjXG10m5ys32OupTNDHC3kEAjUwI0EQ2H+6j1V+WIF
	 /pffm2aG1EcL9klkdpQFV+fPpDlK2d+4MUoJJ4Cvt+W8NnLEi32np3O0c3e+VY3fAUsr0
	 ohvmL9JJmpDTdpgfJc/wLY1dRN/VCmcnRiQJq3wOI6XitMCAiGpwfQ9LDSv/9k3yLvSnA
	 1obiEZkz9zbxL0pb8XjVlMwqIoW2SRhZFPIVkpqyhozuhS7ARducasK2/G72NUkclLBzJ
	 MbPu7zyh/kyTlERFJehmUVnpaoFT+h/gZly8zeXvDFqhMMhwM97J+A7eBLhPA6hfZDw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796152213;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Y3wQbb6qI06etnkswfzJmIZspESchdLaeB2F51ppCdA=;
	b=YzD/5zMlZxHHra1eCrqBAgDnsyq6OGGTI2vVBkAi3I+XJSXijUFYrSXWDF4rmJZ5lL4R
	 Ily0cewlKRzwL3+oHZmBaX+kOjT0SW8CpQ2BlhuJ2we0q70SmcxrHN8QZ8VzVoZPEMIbl
	 sRX6bwctrhf+hK6RhRDBDH6/KmCVNmiPhWjDm2FrIFzmDPdUvV7rsGO4F0IHrfPRMosiG
	 mgKWzgwt+AX38Qmq4BJtzWrw8DurAwEFr7FS4WVCcP/S4AzKdMGZibjeE6cd3yQNByiF1
	 BGWlxdWNPQ24R8z0ARcbMepvcRgh+/BSw+s4YhOIPOWOADqXCbGeFbgBbeu/d3J5xVw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8E6B71F00899;
	Tue,  1 Dec 2026 19:10:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796152213;
	bh=Y3wQbb6qI06etnkswfzJmIZspESchdLaeB2F51ppCdA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=cECJ00y0kTPUlsJUe6QV4b55iYgdfSjA83pCOIGB0Bgkz3FC01JLDV6C1sWkF6Y4w
	 UWsE3sZdjpTMyM3iVXxidQafrE0AiB1iwBS6X8113BkmGxMu4dFERW1Pjbjw0ygdhc
	 VWjg5+KC8ThR6nuNGkXJZ/Nl7XIllcNO/a5ZOsYOvNNowkt+A7rGE2BDFqT6b7ey4q
	 aFWwKbxOhb2X1U88GPt/K0dOG2lCE19+BhZ0UCj32Uvoaqi+lqnwuWsIUHdGe/WTsD
	 XKKxE1EhiUzTr8/m1PLk9t5ZT4l44fL7sjiC1N3hQ3xiFdRbI9WiM5r7o6iDHZ1cv6
	 rHjQen55MeanA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1AEA14EF60;
	Tue,  1 Dec 2026 19:10:12 +0000 (UTC)
From: Arina Kharlamova via B4 Relay <devnull+arina.kharlamova.mbzuai.ac.ae@kernel.org>
Date: Tue, 01 Dec 2026 23:07:01 +0400
Subject: [PATCH 2/6] ASoC: cs35l34: Disable runtime PM on component
 registration failure
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261201-s2p-asoc-rpm-v1-2-477189293ad4@mbzuai.ac.ae>
References: <20261201-s2p-asoc-rpm-v1-0-477189293ad4@mbzuai.ac.ae>
In-Reply-To: <20261201-s2p-asoc-rpm-v1-0-477189293ad4@mbzuai.ac.ae>
To: David Rhodes <david.rhodes@cirrus.com>, 
 Richard Fitzgerald <rf@opensource.cirrus.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Charles Keepax <ckeepax@opensource.cirrus.com>, 
 Zhang Yi <zhangyi@everest-semi.com>, Oder Chiou <oder_chiou@realtek.com>, 
 ChiYuan Huang <cy_huang@richtek.com>, 
 Srinivas Kandagatla <srini@kernel.org>
Cc: linux-sound@vger.kernel.org, patches@opensource.cirrus.com, 
 linux-arm-msm@vger.kernel.org, 
 Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796152210; l=970;
 i=arina.kharlamova@mbzuai.ac.ae; s=20261123; h=from:subject:message-id;
 bh=kBlioHFaoNCPHgKYIYhDx3m1fhghdvvzE9GtSWqU8Iw=;
 b=UYGua3t/Y3J9cYPE97XOSQb/Vsk0triNc+q24fhireTM5lzlAoms9/30m61Z5V3sDygYrK8p0
 C8WeGQkAw/cDpXICf9lCrkBzTq/PapmWz6xJ1r43x54W5B8QfaAFr+5
X-Developer-Key: i=arina.kharlamova@mbzuai.ac.ae; a=ed25519;
 pk=DzQWwMpUtJvSDuzprqvRdbrC72n4Sq8dW6cq3NRt2Mk=
X-Endpoint-Received: by B4 Relay for arina.kharlamova@mbzuai.ac.ae/20261123
 with auth_id=1625
X-Original-From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Reply-To: arina.kharlamova@mbzuai.ac.ae
Content-Transfer-Encoding: 7bit

From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>

cs35l34_i2c_probe() enables runtime PM before it registers the
component, but the error path of the registration does not disable it
again. remove() is not called after a failed probe, so the next probe
warns about an unbalanced pm_runtime_enable().

Disable runtime PM on that error path.

Fixes: c1124c09e103 ("ASoC: cs35l34: Initial commit of the cs35l34 CODEC driver.")
Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
---
 sound/soc/codecs/cs35l34.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/sound/soc/codecs/cs35l34.c b/sound/soc/codecs/cs35l34.c
index 26ac3c2d6e9c..3ba52b23f772 100644
--- a/sound/soc/codecs/cs35l34.c
+++ b/sound/soc/codecs/cs35l34.c
@@ -1093,6 +1093,7 @@ static int cs35l34_i2c_probe(struct i2c_client *i2c_client)
 	if (ret < 0) {
 		dev_err(&i2c_client->dev,
 			"%s: Register component failed\n", __func__);
+		pm_runtime_disable(&i2c_client->dev);
 		goto err_reset;
 	}
 

-- 
Git-157)


