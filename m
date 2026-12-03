Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796264652;
	b=OwULTJT5yot8EcFp5fGFOTe0i8v2JFUdKued88LRdi4cU65aiC4h/yTFuZ+IAuESd/TQ
	 8sqbvEJpsBxlddrbzlHARqyVu32hck+fQ6W54qpzRxBbqa5sqIScjP1iEn9ODMwSuD9im
	 fDNkP2/CieUlTId1OHkfXTgww/HxxBT4ReBXpz4M0NgUZip9x4mQBMJa55VOuccJKZNLW
	 VLKiYIeYv57ar9kcahSK7WGFiZRuIMvrDXtVqc9SQ1n0cic5YYGbb6OWIZH+oleDOtf5H
	 FHnElFxo6eBVpG0DlY8EFhI1/bJoAuMqayYQBUTEz2537Cp/OAZvpT6sXEQEepW9ENQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796264652;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=4co8LIav2iPg5p+VvnWKoaipVKtm4jbOas2pY54Rfkk=;
	b=gRxZir2JCGM7j9jyQNG7Hj7QLVMmbEjuHkDpE4FTpOHSuoSD6OtyRBYr4lbsIe/RMjG5
	 LyCQyZkpR9Lb35Uz9HRu7IvcQIDLEytcFn1a7cAtKZQzGFiFef/vR4QgOh9ncnpX18aID
	 aV+dL7d6BHmT/WcXhDO+6krcs2gnqClu38sCo6d3/ztyXcMGuaAd6N/nRVax+no3F7r2c
	 NThe+zAz3hYnYHbLK/IE9J4Vz73g1Vu9CuHydjEkYfb0oijPzEmNsyjufM1wQcUxUyWkD
	 XsgAvCRlk6zU4yg8mX/mGZ4aSip/lY3eBywZ+828tzxhq/NXe+1y9WXWhd2OoG8w9JA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EzGeFhKz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C4A5606A332
	for <linux-pm@vger.kernel.org>; Thu,  3 Dec 2026 02:24:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EzGeFhKz
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796264652;
	b=VAv9ZsruaJmzYy4+4HIY0JmtbtUpVhY4UUD8erb+oTsLBEeAQ5XPSUuLvWdGrEjF8ewu
	 timc4aNdeO4p5dmzW+xCuPBoBc115EwF31PpyTvtCK48EmdrGYHKbTiHpNKlYkb4h/jqx
	 S6uhoRCf6dq0p+4GJGlE5mQu5FwMQB71hjX/GADuVGrKCrDn86l4J8gs8GSDg8xaVO2kQ
	 PVQibDjDR1ZDqggPhFSebuA0jixCU68zWQzurjez3JTmP56zYtiPlRVRMTMFfQB/7sqo6
	 13JfmmhXPxCdrHdiP0rg5qEmYBzopRQo4VzY5yRrfKYTqJMwp2BN3L58AmVVuRJBkfg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796264652;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=4co8LIav2iPg5p+VvnWKoaipVKtm4jbOas2pY54Rfkk=;
	b=zwP3vIF17wY3uQCW3eFvAQFbSO6WMrGSIO8KPktcA9FGm71sWKw+QV2nLztYb+MoA6Yx
	 Cb66kahss+hjhAkLzzA6xa7tOIegJtjzW9VibisytKlDAIZ7q+JGzQwXCLK6pz14pOG0N
	 qXCrEC6fvFgfXq8hQs27Z7J8n/A4HvpFljhJDWCz6LRdmI5dpOAfC0ioapMYTs3oUlpwd
	 O8mcdDPIhii3Lqtuio/8I7zPDPQP4qyDnHHYgUzOtUb507GnTaxk0RG8dswqtmjEF/M1D
	 9RTYTAJ1bhBC6xClKyCfxz5+3gJflqnhjW7CRfl2gm4PJ3N8rewI1pXhY1qJY40R0qg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 776B71F00893;
	Thu,  3 Dec 2026 02:24:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796264651;
	bh=4co8LIav2iPg5p+VvnWKoaipVKtm4jbOas2pY54Rfkk=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=EzGeFhKzJupBToSQdsdsAqW7WGTbmPGIUXIZsdXq3doK8OX58ULa+SDCpO1/KcSFx
	 QSDddxLtIixEortO/QY1pKekkj9sIyPkoXWJ/SeQEU99hIA9rSDDQ2B57ycuRR/WPd
	 UY9rWK9gr07kzndQBXYNzD6dvpFv6XUMaQsFnvhkGY+rZn6HUaGVlbjjgn8AUP4Pds
	 1ocQO8eXrhlQUxHFvnxzodKXYRr+ctpjppBq18dVoSFZcaS4OGd6pLDFJs4ViE8pRQ
	 sUv8NmuUKAa20UaTpKh35PCe7zYMoukyCY0fxmtDIBrZ7PgIsmIjDZNLELr4XRgO92
	 iFBoKWZa26XfQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 079984F74B;
	Thu,  3 Dec 2026 02:24:11 +0000 (UTC)
From: Weidong Wang via B4 Relay <devnull+weidongw.illinois.edu@kernel.org>
Date: Wed, 02 Dec 2026 20:24:11 -0600
Subject: [PATCH] thermal: int340x: processor_thermal: Fix trip restore on
 resume
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261202-kbug-l2325-v1-1-94711d5ff6f6@illinois.edu>
X-B4-Tracking: v=1; b=H4sIAMrSEGsC/yXMQQ5AMBCF4avIrDXRShVXEQutwSBIi0gad1dsX
 vIt3u/BoSV0UEYeLJ7kaF0CeByBGZqlR0ZtMIhEZDwMm/TRs1mkQjJslcqLXPJGcgiHzWJH1xe
 r6t/u0COa/S3AfT/YHmHibgAAAA==
X-Change-ID: 20261202-kbug-l2325-ed7789851a51
To: "Rafael J. Wysocki" <rafael@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>
Cc: Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>, 
 Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>, 
 linux-pm@vger.kernel.org, Weidong Wang <weidongw@illinois.edu>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796264650; l=2353;
 i=weidongw@illinois.edu; s=20261108; h=from:subject:message-id;
 bh=TMabaqGommTCzDeboEUjFk/voPUK0DBgqAzj5MA77PE=;
 b=wMvCgxnK0kyHon+hobypI/ieeaks/FAG7EnupeLDRZI8q0xXGAIX00CfyWgG0cbIDrYqPTd6M
 VkfyfxxpDGZCaULWVPXIOyJCZYbeBG90euPLauT3JkE2EP15g7uUQE4
X-Developer-Key: i=weidongw@illinois.edu; a=ed25519;
 pk=DR2S1xPEa5sELrWPfOpvUphJQ2VHC+MDc/wJavE/ifg=
X-Endpoint-Received: by B4 Relay for weidongw@illinois.edu/20261108 with
 auth_id=1449
X-Original-From: Weidong Wang <weidongw@illinois.edu>
Reply-To: weidongw@illinois.edu
Content-Transfer-Encoding: 7bit

From: Weidong Wang <weidongw@illinois.edu>

sys_set_trip_temp() programs PROC_THERMAL_MMIO_THRES_0 with the trip
relative to TJ-max (tjmax - temp / 1000) and saves the absolute
temperature in millidegrees in stored_thres. get_trip_temp() decodes
the register the same way.

proc_thermal_pci_resume() however writes stored_thres / 1000, the
absolute temperature in degrees, to THRES_0. With TJ-max of 100 C and
a 90 C trip, 10 is programmed when the trip is set but 90 after resume,
so the hardware thermal interrupt fires at a very different temperature
than the configured trip until the trip is written again.

Read TJ-max in the resume path and write tjmax - stored_thres / 1000,
as sys_set_trip_temp() does.

Found by a static analysis tool.

The fix and this changelog were drafted with AI assistance (Claude Code,
with a second review by OpenAI Codex), then reviewed by the submitter.

Fixes: acd65d5d1cf4 ("thermal/drivers/int340x/processor_thermal: Add PCI MMIO based thermal driver")
Signed-off-by: Weidong Wang <weidongw@illinois.edu>
---
Testing:
- Compile-tested on x86_64 (allmodconfig, W=1):
  drivers/thermal/intel/int340x_thermal/processor_thermal_device_pci.o;
  no new warnings.
- checkpatch.pl --strict: no errors or warnings.
---
 drivers/thermal/intel/int340x_thermal/processor_thermal_device_pci.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/thermal/intel/int340x_thermal/processor_thermal_device_pci.c b/drivers/thermal/intel/int340x_thermal/processor_thermal_device_pci.c
index f218ee247ab4..6d884fb39455 100644
--- a/drivers/thermal/intel/int340x_thermal/processor_thermal_device_pci.c
+++ b/drivers/thermal/intel/int340x_thermal/processor_thermal_device_pci.c
@@ -459,8 +459,11 @@ static int proc_thermal_pci_resume(struct device *dev)
 	pci_info = proc_priv->priv_data;
 
 	if (pci_info->stored_thres) {
+		int tjmax;
+
+		proc_thermal_mmio_read(pci_info, PROC_THERMAL_MMIO_TJMAX, &tjmax);
 		proc_thermal_mmio_write(pci_info, PROC_THERMAL_MMIO_THRES_0,
-					 pci_info->stored_thres / 1000);
+					tjmax - pci_info->stored_thres / 1000);
 		proc_thermal_mmio_write(pci_info, PROC_THERMAL_MMIO_INT_ENABLE_0, 1);
 	}
 

---
base-commit: 52424a7805a05286743a5e9cb2dfe6548480b4af
change-id: 20261202-kbug-l2325-ed7789851a51

Best regards,
--  
Weidong Wang <weidongw@illinois.edu>


