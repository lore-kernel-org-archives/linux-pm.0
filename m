Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796051286;
	b=CTcjfQuVS6/ewgIK41bfih2YeYfa2cECCBsWXlfdlpXUBt5QxgCy2/KPx299EQI+kCLl
	 cOhqr7qCagbeo7QeAQIUAOyxxF5fD9eiG+F9jiWejvB7eUTGVSiuKz7ClPSD6aZvF4uIK
	 m9nB0VgkIGMOS6N8hmuODEfLvBRQRBBaCJ28oxfgMc5OaZe0ZTFfM3zv/rrGQPogmP6QQ
	 MfgDjyL8UX1AMINLXhO/YMG9f2jjl4aQ7StS7Xjt2VCUn2FkK+SdM3/aOAIpthJFZTpJ8
	 ZA/5CeKF3kNLGeOMLDOp+rE957ZL+YSDuOwLauGzbeK1iQs2GC2Z+VWg+/Za9pBcx3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796051286;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 Organization:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	bh=khTf08Q+qyssKKUona0ngjK2sLtfcTlEwFFgBXJOvPE=;
	b=1tMT/xFwyz7nS827NknVOsr1b/f2cEqUW749wdBhPRTXwI2+lQQlQmwYnDqOd46GImUG
	 2c//5nhZ3iACluYyOuDsNW8AQ8WMdBF3lu6w06M9aQmVLMGVtPJ4BhmHpRQ6FEpMYBx55
	 Bc2adpBUblW23JdKm5AedRjkeO9Wo/euGeEIZ83MyhIMroEyii5oYoFOg8cnv+Ly3aKLj
	 qGlDRlK4JhOqD1MGXddApbUgR2gSOs/07laNSjDWbD/waXSkiQ1iHa2oLipddpnFc7w3s
	 S8dSknUAL6yBCNa3uahsDau6Sv27M/X5mECbPFIpampD2/NpQHIkrJA/LUFX/p4nYhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B+FTLTJ9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E971606A31C;
	Mon, 30 Nov 2026 15:08:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B+FTLTJ9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DAAF91F008A0;
	Mon, 30 Nov 2026 15:08:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796051286;
	bh=khTf08Q+qyssKKUona0ngjK2sLtfcTlEwFFgBXJOvPE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=B+FTLTJ93upm54ptilBO4uSCobUu3A175lIVX6UNC+kLaSO8lp7nYRF0O33v0P7S5
	 7RiK0pgDZYC0kzBQ9LXIV6LfSSDJACYEimvs51xkcZ2+cR9roT1NRqzmVwHGiOFRTV
	 nKAcLyK7ak1koUHqV5YDi9zv1cUj+yZSdiOyKsy2nkxJYcJFSYQBqF6Ma4QK7GKIfz
	 ZDcIExBG6NuE0h9GudrVUeJuFeqV3Isgdd3u0pYTCNolWjpm91jOxwmaPnzCgN+Sin
	 rFJb2yIMg8jBdS3SSnVF4SOrMIw653JtHZfxtB2xP7nER7UNYOOhE4Ncmk5zw2xzvk
	 f+KzrGSNjjEWg==
From: "Rafael J. Wysocki" <rafael@kernel.org>
To: Linux PM <linux-pm@vger.kernel.org>
Cc: Brian Norris <briannorris@chromium.org>,
 Alan Stern <stern@rowland.harvard.edu>,
 Sakari Ailus <sakari.ailus@linux.intel.com>,
 Ulf Hansson <ulf.hansson@oss.qualcomm.com>,
 Linux Driver Core Development <driver-core@lists.linux.dev>
Subject:
 [PATCH v2 1/2] PM: runtime: Drop redundant last_busy update from rpm_resume()
Date: Mon, 30 Nov 2026 16:04:55 +0100
Message-ID: <2294698.irdbgypaU6@rafael.j.wysocki>
Organization: Linux Kernel Development - Intel
In-Reply-To: <5129504.GXAFRqVoOG@rafael.j.wysocki>
References: <5129504.GXAFRqVoOG@rafael.j.wysocki>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7Bit
Content-Type: text/plain; charset="utf-8"

From: "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>

Since rpm_idle() updates the last_busy timestamp of the device
unconditionally and rpm_resume() calls it after resuming the
device successfully, the direct last_busy update after changing
the runtime PM status of the device to RPM_ACTIVE is redundant.

Drop it.

No intentional functional impact.

Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
---

Applies on top of

https://lore.kernel.org/linux-pm/4779892.LvFx2qVVIh@rafael.j.wysocki/

---
 drivers/base/power/runtime.c |    1 -
 1 file changed, 1 deletion(-)

--- a/drivers/base/power/runtime.c
+++ b/drivers/base/power/runtime.c
@@ -1004,7 +1004,6 @@ static int rpm_resume(struct device *dev
 	} else {
  no_callback:
 		__update_runtime_status(dev, RPM_ACTIVE);
-		pm_runtime_mark_last_busy(dev);
 		if (parent)
 			atomic_inc(&parent->power.child_count);
 	}



