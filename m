Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796494476;
	b=rM+i7FPN4HcM2e4Wlx8AAmn34OChlEeOEzTkaXuYcNhC+VHg9xMFf+yB7qKP650/4SfE
	 dWVOasIVtXhD4Vhe4e8GFHRJ2DvwIdm0ulhB0v1kZnd1/B26b8R7PLSDxa87IKb+QxxSu
	 SHbIzguz4fCOsNpU8sM73CkunnqyHXINgXMyYQIANoa2I/tkE0blocPfc6wJscn5a671p
	 FN1VoeskBO3jnJ9Udg/DfeiZ6JwOfFfc6j28hkimrq0ZZUCyRv7qyDwME47Zjm/cPKB4e
	 hr/XlLoEadFm9Qu73fhp132QEemxLFWdoZNc40maUVExYEgg0qNwNnlQ+PbIkw1Hqtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796494476;
	h=Received:Received:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=7aNfZszwqA5eF8Um1G/GU/fiO9oWfShS31RRmjtisWo=;
	b=K1TS32IFAq1SnlQ8WtIC0bArMb7bnwEZfIsTrGnBX5yOQoTzgtCG18XdAFRRXHNb2hRj
	 KCqvGtKwY+LuheyjJbVOnwmuaj3WNQo5gxzEkfLS5B3jy22y2sPBstDaKGQIJLNp7uuXY
	 tZDx4jCEgRhmhcgDyQ2oJHuc3s/Y9IhnFgQk2B1PTUB7LVZjzlQkHvdk1tMQPnvcoOuuI
	 twhXPJeXcQy7e/Pc/aGsX16Na5KFqfE2c64lFzV980LR92f0VlwoPLxewutSBOr9y8h5B
	 wZ5zagLmT9uapFmQr4ShZvLmbwrbkuYugjErCI9s55RRfbycCTzl+6CNzD/g75sI0GQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE658606A31F;
	Sat,  5 Dec 2026 18:14:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 55BBD1F00936;
	Sat,  5 Dec 2026 18:14:36 +0000 (UTC)
Received: by venus (Postfix, from userid 1000)
	id BDE6518205E; Sat, 05 Dec 2026 19:14:34 +0100 (CET)
From: Sebastian Reichel <sebastian.reichel@collabora.com>
To: Sebastian Reichel <sre@kernel.org>, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Cc: Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, Juan Yescas <jyescas@google.com>, 
 kernel-team@android.com, linux-pm@vger.kernel.org, stable@vger.kernel.org
In-Reply-To: <20261126-psy-core-supplier-fixes-v1-1-33de6aa53cd8@linaro.org>
References: <20261126-psy-core-supplier-fixes-v1-1-33de6aa53cd8@linaro.org>
Subject: Re: [PATCH] power: supply: core: fix use-after-free of supplier
 names
Message-Id: <179649447475.229271.7421372818137694792.b4-ty@b4>
Date: Sat, 05 Dec 2026 19:14:34 +0100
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
Content-Transfer-Encoding: 8bit
X-Mailer: b4 0.16.0


On Thu, 26 Nov 2026 12:07:52 +0000, André Draszik wrote:
> A consumer's psy->supplied_from[] array keeps pointing at the supplier's
> desc->name after the supplier is unregistered. That pointer dangles once
> the name is freed or when the name lives in the supplier's module
> .rodata and the module is unloaded.
> 
> Every subsequent power_supply_changed() passes that freed pointer to
> strcmp() in __power_supply_is_supplied_by(), triggering a
> use-after-free. If the freed memory is poisoned or reused, consumers
> also fail to match the supplier when it is bound again:
> 
> [...]

Applied, thanks!

[1/1] power: supply: core: fix use-after-free of supplier names
      commit: ae66bd41b86fd8f69950054d5de8c721550161da

Best regards,
-- 
Sebastian Reichel <sebastian.reichel@collabora.com>

