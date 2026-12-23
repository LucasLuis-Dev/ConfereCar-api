package br.com.conferecar.api.domain.model;

import java.util.UUID;

public record ReviewVideo(
        UUID id,
        String youtubeVideoId,
        String channelName,
        String title,
        String channelOpinion,
        String verdict,
        int displayOrder
) {
}
