package br.com.conferecar.api.infrastructure.adapter.out.persistence.entity;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.FetchType;
import jakarta.persistence.Id;
import jakarta.persistence.JoinColumn;
import jakarta.persistence.ManyToOne;
import jakarta.persistence.Table;
import java.util.UUID;

@Entity
@Table(name = "review_videos", schema = "catalog_db")
public class ReviewVideoEntity {

    @Id
    private UUID id;

    @ManyToOne(fetch = FetchType.LAZY, optional = false)
    @JoinColumn(name = "generation_id", nullable = false)
    private VehicleGenerationEntity generation;

    @Column(name = "youtube_video_id", nullable = false, length = 20)
    private String youtubeVideoId;

    @Column(name = "channel_name", nullable = false, length = 120)
    private String channelName;

    @Column(nullable = false, length = 240)
    private String title;

    @Column(name = "channel_opinion", nullable = false, columnDefinition = "text")
    private String channelOpinion;

    @Column(nullable = false, length = 24)
    private String verdict;

    @Column(name = "display_order", nullable = false)
    private int displayOrder;

    protected ReviewVideoEntity() {
    }

    public UUID getId() {
        return id;
    }

    public String getYoutubeVideoId() {
        return youtubeVideoId;
    }

    public String getChannelName() {
        return channelName;
    }

    public String getTitle() {
        return title;
    }

    public String getChannelOpinion() {
        return channelOpinion;
    }

    public String getVerdict() {
        return verdict;
    }

    public int getDisplayOrder() {
        return displayOrder;
    }
}
