Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796314453;
	b=O5k6Vmqtvf3Sj6kxtUbRvuPYH6tDQA71CEN5IqHfw+odF5Zb2D6rTB+VD6aComZO0X0P
	 Cnn82fKzJQBxKLcSNpJ0Ml5qW59Uq3af7iWkJGAjm2L3IXtz/qBSkIV9T31Oh13fZE/ir
	 3G8Fp1ZMmP+pqwcpxx7uVeYwj93zbd7r54wyyPcg8RqyqlYFWGiq4haPe0f1pm9OmRn/k
	 s/eXxhyuRczcef71cBGoTzN/4gXw73X3OPEEJLzyMAwRL0T7pkmNF64Q81gZ0sO8i/N07
	 2TZBvl+PVm7mY63boZCzfI+e3xNtwh3ODFmRwfPFMShoI5ZuqH7skGP1LRXeTKqENbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796314453;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=f417B38yzkQ8dSoMWp4hDd8lXBuxSaqjLfACoMXVCng=;
	b=SdTlDZcQP7BvILogFSNBJu23m++Zplzbipndu2STYr5NmTMWxtMhucvJkf+A9KMgE5iD
	 AqbIV1LBMc+Osjt3Dz4htHwUKbNaWbzc+QcqngKqid9UrsVFYJByhB1CZ6/fhrQYNMzfI
	 Jd/vo4Ymmegzj+Q5trQJtFjPsik1xPVSmD7wu5PsgjCeR9D7Z/Yq83q9lXnfHgABLkXTV
	 tM5VdHWcZ3bXJTf4PudkykxSMpB/ix+V8SMDK/0wg9iOOfE7FshSkqzKs/A8+vDOexfav
	 FofA4QLM3CtjAXsdt8DENj55jhh/cdyxmJsOJKhXsH0bVkLtFX9JpGfBrsa/fE16SPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jy64hVMm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18E2E606A322;
	Thu,  3 Dec 2026 16:14:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jy64hVMm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ADF471F0089A;
	Thu,  3 Dec 2026 16:14:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796314452;
	bh=f417B38yzkQ8dSoMWp4hDd8lXBuxSaqjLfACoMXVCng=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Jy64hVMmkvzZjS1+w+aI1svrLIMxNwswJWO34iUfBHqXi6LBa7pFiFFkYS9aCRbRP
	 hvbr1SM/3nP7NPxexHNA205ybFG8UEBUjlr+Ahy1ShUGMZ50VLhtTjBmrj4LTEhLOi
	 F34gfvEC1Wz1cRKAyE0sFdlHEqa/DyI/IbKjx1s79LKl65Gkj5FCmr1LOP4ivEp0lK
	 37tYiVfjfKE4Zxtdptqa5msONanLkDs3N6vMj8KdMvwylfRLpHQjEZ3obb2Re1EyPs
	 KWga33rPDEYumxWPtLvo+eezzf76i/Z92+KZvxAXThpWzS8gtNvL114yYTpuhxMC8u
	 jNLV19aN8NG3Q==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Sebastian Reichel <sre@kernel.org>,
	Tony Lindgren <tony@atomide.com>,
	Svyatoslav Ryhel <clamor95@gmail.com>,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: stable@vger.kernel.org
Subject: [PATCH 08/10] power: supply: cpcap-battery: Release battery info in cpcap_battery_update_battery_data()
Date: Thu,  3 Dec 2026 16:12:29 +0000
Message-ID: <20261203161316.319090-9-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
In-Reply-To: <20261203161316.319090-1-lee@kernel.org>
References: <20261203161316.319090-1-lee@kernel.org>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

cpcap_battery_update_battery_data() allocates battery info via
power_supply_get_battery_info(), copies five integer fields, and
returns without calling power_supply_put_battery_info().  When the
nvmem device is absent, repeated sysfs reads invoke this helper and
continuously leak devres allocations.

Release the temporary battery info via power_supply_put_battery_info()
before returning.

Fixes: f0c8407c83a5 ("power: supply: cpcap-battery: pass static battery cell data from device tree")
Closes: https://sashiko.dev/#/bug/linux-02b35419-d9a3-425a-9d0f-1b01b1ec2adc
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/power/supply/cpcap-battery.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/power/supply/cpcap-battery.c b/drivers/power/supply/cpcap-battery.c
index 808714c6ce95..1981d52a3ed8 100644
--- a/drivers/power/supply/cpcap-battery.c
+++ b/drivers/power/supply/cpcap-battery.c
@@ -426,6 +426,8 @@ static void cpcap_battery_update_battery_data(struct cpcap_battery_ddata *ddata)
 	if (info->constant_charge_voltage_max_uv > 0)
 		ddata->config.bat.constant_charge_voltage_max_uv =
 			info->constant_charge_voltage_max_uv;
+
+	power_supply_put_battery_info(ddata->psy, info);
 }
 
 static void cpcap_battery_detect_battery_type(struct cpcap_battery_ddata *ddata)
-- 
2.56.1.911.g883d8bcb20-goog

